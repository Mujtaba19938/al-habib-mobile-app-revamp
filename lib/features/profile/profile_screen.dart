import 'package:flutter/material.dart';

import '../../app_routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../ui/widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Scaffold(
      backgroundColor: c.surface,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          HeroHeader(
            title: 'Profile',
            bottom: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: c.accent,
                  child: Text(
                    MockData.firstName.characters.first,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                      fontSize: 26,
                    ),
                  ),
                ),
                const SizedBox(width: Space.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        MockData.userName,
                        style: TextStyle(
                          color: c.onHero,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: Space.xs),
                      Text(
                        MockData.maskedIban,
                        style: TextStyle(color: c.onHeroMuted, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -Space.lg),
              child: ContentSheet(
                padding: const EdgeInsets.only(top: Space.md),
                child: Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(
                      Space.xl,
                      0,
                      Space.xl,
                      Space.xxl,
                    ),
                    children: [
                      const SectionHeader(title: 'Personal details'),
                      const SizedBox(height: Space.md),
                      const InfoPanel(
                        rows: [
                          ('Customer ID', Text('CIF •••• 4821')),
                          ('Mobile', Text('+92 3•• ••• •123')),
                          ('Email', Text('s•••@example.com')),
                          ('Last login', Text('11 Aug, 12:29 PM')),
                        ],
                      ),
                      const SizedBox(height: Space.xl),
                      MenuRow(
                        icon: Icons.settings_outlined,
                        title: 'Settings',
                        subtitle: 'Dark mode, security, notifications',
                        onTap: () =>
                            Navigator.of(context).pushNamed(AppRoutes.settings),
                      ),
                      MenuRow(
                        icon: Icons.power_settings_new_rounded,
                        title: 'Log out',
                        destructive: true,
                        trailing: const SizedBox.shrink(),
                        onTap: () =>
                            Navigator.of(context).pushNamedAndRemoveUntil(
                          AppRoutes.login,
                          (_) => false,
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
