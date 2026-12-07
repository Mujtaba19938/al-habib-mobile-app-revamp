import 'dart:ui' show Brightness, PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Owns light/dark mode. First launch follows the phone; once the user
/// flips the toggle, that choice is saved and used on later launches.
class ThemeController extends ChangeNotifier {
  ThemeController({required bool isDark, SharedPreferences? prefs})
      : _isDark = isDark,
        _prefs = prefs;

  static const _key = 'theme_mode';

  bool _isDark;
  final SharedPreferences? _prefs;

  bool get isDark => _isDark;

  static Future<ThemeController> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);
    final isDark = saved == null
        ? PlatformDispatcher.instance.platformBrightness == Brightness.dark
        : saved == 'dark';
    return ThemeController(isDark: isDark, prefs: prefs);
  }

  void set({required bool dark}) {
    if (dark == _isDark) return;
    _isDark = dark;
    notifyListeners();
    // Persistence is best-effort; the UI has already switched.
    _prefs?.setString(_key, dark ? 'dark' : 'light');
  }
}

/// Makes the [ThemeController] reachable from any widget.
class ThemeScope extends InheritedNotifier<ThemeController> {
  const ThemeScope({
    super.key,
    required ThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static ThemeController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ThemeScope>();
    assert(scope != null, 'ThemeScope missing above this context');
    return scope!.notifier!;
  }
}
