import 'package:flutter/material.dart';

import '../../app_routes.dart';
import '../../data/mock_data.dart';
import '../../theme/app_theme.dart';
import '../../ui/widgets.dart';
import '../menu/side_menu.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _hidden = false;
  int _tab = 0;

  void _open(String route) => Navigator.of(context).pushNamed(route);

  void _showMore() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final c = HabibColors.of(ctx);
        const items = [
          (Icons.star_outline_rounded, 'Favorites'),
          (Icons.person_add_alt_1_outlined, 'Payees & Billers'),
          (Icons.event_repeat_outlined, 'Repeat Transfers'),
        ];
        return ContentSheet(
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SectionHeader(title: 'More actions'),
                const SizedBox(height: Space.sm),
                for (final (icon, label) in items)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: c.panel,
                      child: Icon(icon, color: c.primary),
                    ),
                    title: Text(
                      label,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    trailing: Icon(Icons.chevron_right, color: c.textMuted),
                    onTap: () => Navigator.of(ctx).pop(),
                  ),
                const SizedBox(height: Space.lg),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final main = MockData.accounts.first;
    return Scaffold(
      key: _scaffoldKey,
      drawer: const SideMenu(),
      backgroundColor: c.surface,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GlowHero(
                      child: SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(
                            Space.xl,
                            Space.md,
                            Space.xl,
                            Space.xxxl + Space.lg,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _TopBar(
                                onMenu: () =>
                                    _scaffoldKey.currentState?.openDrawer(),
                                onProfile: () => _open(AppRoutes.profile),
                              ),
                              const SizedBox(height: Space.xxxl),
                              Text(
                                'Available balance',
                                style: TextStyle(
                                  color: c.onHeroMuted,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: Space.xs),
                              Row(
                                children: [
                                  Expanded(
                                    child: Align(
                                      alignment:
                                          AlignmentDirectional.centerStart,
                                      child: BalanceText(
                                        amount: main.balance,
                                        hidden: _hidden,
                                        onToggle: () =>
                                            setState(() => _hidden = !_hidden),
                                      ),
                                    ),
                                  ),
                                  _AccountChip(masked: main.masked),
                                ],
                              ),
                              const SizedBox(height: Space.xxl),
                              Row(
                                children: [
                                  Expanded(
                                    child: QuickActionTile(
                                      icon: Icons.north_east_rounded,
                                      label: 'Transfer',
                                      onTap: () => _open(AppRoutes.transfer),
                                    ),
                                  ),
                                  const SizedBox(width: Space.md),
                                  Expanded(
                                    child: QuickActionTile(
                                      icon: Icons.receipt_long_outlined,
                                      label: 'Pay Bills',
                                      onTap: () => _open(AppRoutes.bills),
                                    ),
                                  ),
                                  const SizedBox(width: Space.md),
                                  Expanded(
                                    child: QuickActionTile(
                                      icon: Icons.bolt_rounded,
                                      label: 'Instant',
                                      onTap: () => _open(AppRoutes.transfer),
                                    ),
                                  ),
                                  const SizedBox(width: Space.md),
                                  Expanded(
                                    child: QuickActionTile(
                                      icon: Icons.more_horiz_rounded,
                                      label: 'More',
                                      onTap: _showMore,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -Space.xxl),
                      child: ContentSheet(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SectionHeader(title: 'Accounts'),
                            const SizedBox(height: Space.sm),
                            for (final a in MockData.accounts)
                              _AccountRow(account: a, hidden: _hidden),
                            const SizedBox(height: Space.xl),
                            SectionHeader(
                              title: 'Recent Activity',
                              trailing: PillChip(
                                label: 'All activity',
                                icon: Icons.keyboard_arrow_down_rounded,
                                onTap: () {},
                              ),
                            ),
                            const SizedBox(height: Space.xs),
                            Text(
                              'Today',
                              style: TextStyle(
                                color: c.textMuted,
                                fontSize: 12,
                              ),
                            ),
                            for (final a in MockData.activity)
                              ActivityRow(activity: a),
                            const SizedBox(height: 110),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(bottom: Space.lg),
                child: FloatingNavBar(
                  index: _tab,
                  onSelect: (i) => setState(() => _tab = i),
                  onAction: () => _open(AppRoutes.transfer),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onMenu, required this.onProfile});
  final VoidCallback onMenu;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Row(
      children: [
        Tooltip(
          message: 'Open profile',
          child: Semantics(
            button: true,
            child: GestureDetector(
              onTap: onProfile,
              child: CircleAvatar(
                radius: 22,
                backgroundColor: c.accent,
                child: Text(
                  MockData.firstName.characters.first,
                  style: TextStyle(
                    color: c.hero,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: Space.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning,',
                style: TextStyle(color: c.onHeroMuted, fontSize: 12),
              ),
              Text(
                MockData.userName,
                style: TextStyle(
                  color: c.onHero,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        _SquareIconButton(
          icon: Icons.menu_rounded,
          tooltip: 'Menu',
          onTap: onMenu,
        ),
        const SizedBox(width: Space.sm),
        _SquareIconButton(
          icon: Icons.notifications_none_rounded,
          tooltip: 'Notifications',
          dot: true,
          onTap: () {},
        ),
      ],
    );
  }
}

class _SquareIconButton extends StatelessWidget {
  const _SquareIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.dot = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool dot;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Tooltip(
      message: tooltip,
      child: Material(
        color: c.onHero.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Radii.sm),
          side: BorderSide(color: c.onHero.withValues(alpha: 0.15)),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(Radii.sm),
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(icon, color: c.onHero, size: 22),
                if (dot)
                  PositionedDirectional(
                    top: 10,
                    end: 11,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: c.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AccountChip extends StatelessWidget {
  const _AccountChip({required this.masked});
  final String masked;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(
        Space.xs,
        Space.xs,
        Space.sm,
        Space.xs,
      ),
      decoration: BoxDecoration(
        color: c.onHero.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(Radii.sm - 4),
        border: Border.all(color: c.onHero.withValues(alpha: 0.15)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 28,
            height: 18,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [c.primary, c.hero]),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: Space.sm),
          Text(masked, style: TextStyle(color: c.onHero, fontSize: 12)),
        ],
      ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({required this.account, required this.hidden});
  final Account account;
  final bool hidden;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(Radii.sm),
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.md - 2),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: c.panel,
                borderRadius: BorderRadius.circular(Radii.sm),
              ),
              child: Icon(account.icon, color: c.primary, size: 21),
            ),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: c.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    account.masked,
                    style: TextStyle(fontSize: 12, color: c.textMuted),
                  ),
                ],
              ),
            ),
            Text(
              hidden ? 'PKR ••••' : formatPkr(account.balance),
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: c.text,
              ),
            ),
            const SizedBox(width: Space.xs),
            Icon(Icons.chevron_right_rounded, color: c.textMuted),
          ],
        ),
      ),
    );
  }
}
