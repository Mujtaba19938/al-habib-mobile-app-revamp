import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../../theme/theme_controller.dart';
import '../../theme/theme_reveal.dart';
import '../../ui/widgets.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _switchKey = GlobalKey();
  bool _notifications = true;

  /// Starts the circular reveal from the centre of the dark-mode switch.
  void _toggleTheme() {
    final box = _switchKey.currentContext?.findRenderObject() as RenderBox?;
    final center = box == null
        ? MediaQuery.sizeOf(context).center(Offset.zero)
        : box.localToGlobal(box.size.center(Offset.zero));
    ThemeRevealHost.toggle(context, center);
  }

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final isDark = ThemeScope.of(context).isDark;
    return Scaffold(
      backgroundColor: c.surface,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const HeroHeader(title: 'Settings'),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -Space.lg),
              child: ContentSheet(
                padding: const EdgeInsets.only(top: Space.md),
                child: Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      Space.lg,
                      0,
                      Space.lg,
                      Space.xxl,
                    ),
                    children: [
                      const _Section('Appearance'),
                      MenuRow(
                        icon: isDark
                            ? Icons.dark_mode_rounded
                            : Icons.light_mode_rounded,
                        title: 'Dark mode',
                        subtitle: isDark ? 'On' : 'Off',
                        onTap: _toggleTheme,
                        trailing: Switch(
                          key: _switchKey,
                          value: isDark,
                          onChanged: (_) => _toggleTheme(),
                        ),
                      ),
                      const SizedBox(height: Space.lg),
                      const _Section('Security'),
                      MenuRow(
                        icon: Icons.lock_reset_rounded,
                        title: 'Change password',
                        onTap: () {},
                      ),
                      MenuRow(
                        icon: Icons.fingerprint_rounded,
                        title: 'Login methods',
                        subtitle: 'PIN, Pattern, Touch ID',
                        onTap: () {},
                      ),
                      const SizedBox(height: Space.lg),
                      const _Section('Notifications'),
                      MenuRow(
                        icon: Icons.notifications_none_rounded,
                        title: 'Transaction alerts',
                        subtitle: _notifications ? 'On' : 'Off',
                        onTap: () =>
                            setState(() => _notifications = !_notifications),
                        trailing: Switch(
                          value: _notifications,
                          onChanged: (v) => setState(() => _notifications = v),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Padding(
      padding:
          const EdgeInsets.fromLTRB(Space.sm, Space.sm, Space.sm, Space.sm),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          letterSpacing: 0.8,
          fontWeight: FontWeight.w600,
          color: c.textMuted,
        ),
      ),
    );
  }
}
