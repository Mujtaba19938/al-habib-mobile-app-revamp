import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'theme_controller.dart';

/// Circular theme reveal.
///
/// Snapshots the current screen, switches the theme underneath, then cuts a
/// growing circular hole in the snapshot from the tap point so the new
/// theme spreads outward. Mount once via `MaterialApp.builder`.
class ThemeRevealHost extends StatefulWidget {
  const ThemeRevealHost({super.key, required this.child});

  final Widget child;

  static const duration = Duration(milliseconds: 550);

  /// Toggles light/dark mode, revealing the new theme from [globalCenter].
  static Future<void> toggle(BuildContext context, Offset globalCenter) {
    final host = context.findAncestorStateOfType<ThemeRevealHostState>();
    assert(host != null, 'ThemeRevealHost missing; mount it in builder');
    return host!.toggle(globalCenter);
  }

  @override
  State<ThemeRevealHost> createState() => ThemeRevealHostState();
}

class ThemeRevealHostState extends State<ThemeRevealHost>
    with SingleTickerProviderStateMixin {
  final _boundaryKey = GlobalKey();
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: ThemeRevealHost.duration,
  );
  late final Animation<double> _progress = CurvedAnimation(
    parent: _anim,
    curve: Curves.easeInOutCubic,
  );

  ui.Image? _snapshot;
  Offset _center = Offset.zero;
  bool _busy = false;

  Future<void> toggle(Offset globalCenter) async {
    if (_busy) return; // ignore taps while a reveal is running
    final controller = ThemeScope.of(context);
    final target = !controller.isDark;

    final boundary = _boundaryKey.currentContext?.findRenderObject();
    if (MediaQuery.disableAnimationsOf(context) ||
        boundary is! RenderRepaintBoundary) {
      controller.set(dark: target);
      return;
    }

    _busy = true;
    try {
      final dpr = MediaQuery.devicePixelRatioOf(context);
      final image = await boundary.toImage(pixelRatio: dpr);
      if (!mounted) {
        image.dispose();
        return;
      }
      final box = context.findRenderObject()! as RenderBox;
      setState(() {
        _snapshot = image;
        _center = box.globalToLocal(globalCenter);
      });
      controller.set(dark: target);
      await _anim.forward(from: 0);
      if (!mounted) return;
      setState(() => _snapshot = null);
      image.dispose();
    } finally {
      _busy = false;
    }
  }

  @override
  void dispose() {
    _anim.dispose();
    _snapshot?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final snapshot = _snapshot;
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(key: _boundaryKey, child: widget.child),
        if (snapshot != null)
          Positioned.fill(
            // Absorbs taps for the length of the reveal.
            child: AbsorbPointer(
              child: ExcludeSemantics(
                child: AnimatedBuilder(
                  animation: _progress,
                  builder: (context, _) => LayoutBuilder(
                    builder: (context, box) => ClipPath(
                      clipper: _HoleClipper(
                        center: _center,
                        radius: _progress.value *
                            _farthestCorner(_center, box.biggest),
                      ),
                      child: RawImage(image: snapshot, fit: BoxFit.fill),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  static double _farthestCorner(Offset c, Size s) {
    final dx = math.max(c.dx, s.width - c.dx);
    final dy = math.max(c.dy, s.height - c.dy);
    return math.sqrt(dx * dx + dy * dy);
  }
}

/// Full rect minus a circle: the old-theme snapshot with a growing hole.
class _HoleClipper extends CustomClipper<Path> {
  const _HoleClipper({required this.center, required this.radius});

  final Offset center;
  final double radius;

  @override
  Path getClip(Size size) => Path()
    ..fillType = PathFillType.evenOdd
    ..addRect(Offset.zero & size)
    ..addOval(Rect.fromCircle(center: center, radius: radius));

  @override
  bool shouldReclip(_HoleClipper old) =>
      old.center != center || old.radius != radius;
}
