import 'package:flutter/material.dart';

import '../../app_routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../ui/widgets.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  static const _items = [
    (Icons.account_balance_wallet_outlined, 'Accounts', null),
    (Icons.credit_card_rounded, 'Credit Cards', null),
    (Icons.swap_horiz_rounded, 'Payments & Transfers', AppRoutes.transfer),
    (Icons.workspace_premium_outlined, 'Certificates', null),
    (Icons.settings_outlined, 'Settings', null),
    (Icons.mail_outline_rounded, 'Mail Box', null),
    (Icons.location_on_outlined, 'ATM / Branch Locator', null),
  ];

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Drawer(
      backgroundColor: c.surface,
      width: 320,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.horizontal(
          end: Radius.circular(Radii.lg),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GlowHero(
            intensity: 0.7,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  Space.xl,
                  Space.xl,
                  Space.xl,
                  Space.xxl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: c.accent,
                      child: Text(
                        MockData.firstName.characters.first,
                        style: TextStyle(
                          color: c.text,
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: Space.md),
                    Text(
                      MockData.userName,
                      style: TextStyle(
                        color: c.onHero,
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: Space.xs),
                    Text(
                      MockData.maskedIban,
                      style: TextStyle(color: c.onHeroMuted, fontSize: 12),
                    ),
                    const SizedBox(height: Space.md),
                    PillChip(
                      label: MockData.lastLogin,
                      background: c.onHero.withValues(alpha: 0.12),
                      foreground: c.onHero,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.md,
                vertical: Space.md,
              ),
              children: [
                for (final (icon, label, route) in _items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Space.xs),
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(Radii.sm),
                      ),
                      leading: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: c.panel,
                          borderRadius: BorderRadius.circular(Radii.sm - 2),
                        ),
                        child: Icon(icon, color: c.primary, size: 21),
                      ),
                      title: Text(
                        label,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: c.text,
                        ),
                      ),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        color: c.textMuted,
                      ),
                      onTap: () {
                        final nav = Navigator.of(context);
                        nav.pop();
                        if (route != null) nav.pushNamed(route);
                      },
                    ),
                  ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(Space.lg),
              child: PrimaryButton(
                label: 'Log out',
                icon: Icons.power_settings_new_rounded,
                onPressed: () =>
                    Navigator.of(context)
                        .pushNamedAndRemoveUntil(AppRoutes.login, (_) => false),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
