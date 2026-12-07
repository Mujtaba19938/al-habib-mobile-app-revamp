import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Dark hero background with a blurred green→yellow glow and two
/// abstract arrow shapes, mirroring the reference's orange glow in the
/// original app's colours.
class GlowHero extends StatelessWidget {
  const GlowHero({super.key, required this.child, this.intensity = 1});

  final Widget child;

  /// 0..1 — how strong the glow is (login uses 1, compact headers ~0.6).
  final double intensity;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(color: c.hero),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: ExcludeSemantics(
                child: ClipRect(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              center: const Alignment(0.6, -0.4),
                              radius: 1.1,
                              colors: [
                                c.accent.withValues(alpha: 0.55 * intensity),
                                c.primaryBright.withValues(
                                  alpha: 0.55 * intensity,
                                ),
                                c.primaryDeep.withValues(
                                  alpha: 0.6 * intensity,
                                ),
                                c.hero,
                              ],
                              stops: const [0, 0.3, 0.62, 1],
                            ),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _ArrowShapesPainter(
                            a: c.onHero.withValues(alpha: 0.22 * intensity),
                            b: c.accent.withValues(alpha: 0.35 * intensity),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                          child: const SizedBox.expand(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _ArrowShapesPainter extends CustomPainter {
  _ArrowShapesPainter({required this.a, required this.b});
  final Color a;
  final Color b;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    // Rounded parallelogram "arrow" forms, echoing the reference logo blob.
    final p1 = Path()
      ..moveTo(-w * 0.1, h * 0.55)
      ..lineTo(w * 0.35, h * 0.08)
      ..lineTo(w * 0.62, h * 0.08)
      ..lineTo(w * 0.17, h * 0.55)
      ..close();
    final p2 = Path()
      ..moveTo(w * 0.32, h * 0.62)
      ..lineTo(w * 0.78, h * 0.15)
      ..lineTo(w * 1.1, h * 0.15)
      ..lineTo(w * 0.64, h * 0.62)
      ..close();
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(p1, paint..color = a);
    canvas.drawPath(p2, paint..color = b);
  }

  @override
  bool shouldRepaint(_ArrowShapesPainter old) => old.a != a || old.b != b;
}
