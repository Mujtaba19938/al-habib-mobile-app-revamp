import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import 'glow_hero.dart';

export 'glow_hero.dart';

/// Large amount with dimmed decimals and an optional hide toggle.
class BalanceText extends StatelessWidget {
  const BalanceText({
    super.key,
    required this.amount,
    this.hidden = false,
    this.onToggle,
    this.size = 40,
    this.dark = true,
  });

  final double amount;
  final bool hidden;
  final VoidCallback? onToggle;
  final double size;

  /// true = on the dark hero (white text).
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final fg = dark ? c.onHero : c.text;
    final dim = dark ? c.onHeroMuted.withValues(alpha: 0.45) : c.textMuted;
    final (whole, dec) = splitAmount(amount);
    final style = TextStyle(
      fontSize: size,
      fontWeight: FontWeight.w600,
      letterSpacing: -1.2,
      height: 1.1,
      color: fg,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: Semantics(
            label: hidden ? 'Balance hidden' : formatPkr(amount),
            excludeSemantics: true,
            child: Text.rich(
              TextSpan(
                children: hidden
                    ? [TextSpan(text: 'PKR ••••••', style: style)]
                    : [
                        TextSpan(
                          text: 'PKR ',
                          style: style.copyWith(
                            fontSize: size * 0.45,
                            letterSpacing: 0,
                            color: dim,
                          ),
                        ),
                        TextSpan(text: whole, style: style),
                        TextSpan(
                          text: dec,
                          style: style.copyWith(color: dim),
                        ),
                      ],
              ),
            ),
          ),
        ),
        if (onToggle != null) ...[
          const SizedBox(width: Space.sm),
          IconButton(
            tooltip: hidden ? 'Show balance' : 'Hide balance',
            onPressed: onToggle,
            icon: Icon(
              hidden
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: c.onHeroMuted,
            ),
          ),
        ],
      ],
    );
  }
}

/// Soft rounded square action (reference: Top up / Send / Swap / More).
class QuickActionTile extends StatelessWidget {
  const QuickActionTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      // The whole tile (square + label) is the tap target.
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            Material(
              color: c.accentSoft.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(Radii.sm + 2),
              child: InkWell(
                borderRadius: BorderRadius.circular(Radii.sm + 2),
                onTap: onTap,
                child: SizedBox(
                  height: 56,
                  width: double.infinity,
                  child: Icon(icon, color: c.hero, size: 22),
                ),
              ),
            ),
            const SizedBox(height: Space.sm),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: c.onHero,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// White sheet with large top radius and grab handle.
class ContentSheet extends StatelessWidget {
  const ContentSheet({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(Space.xl, Space.md, Space.xl, 0),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    // A Material (not a DecoratedBox) so ListTiles/InkWells inside show ink.
    return Material(
      color: c.surface,
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(Radii.lg),
      ),
      child: Padding(
        padding: padding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: Space.lg),
            child,
          ],
        ),
      ),
    );
  }
}

class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: c.line,
          borderRadius: BorderRadius.circular(Radii.pill),
        ),
      ),
    );
  }
}

/// Round icon avatar + title/subtitle + right amount.
class ActivityRow extends StatelessWidget {
  const ActivityRow({super.key, required this.activity});
  final Activity activity;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final incoming = activity.amount > 0;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.md - 2),
      child: Row(
        children: [
          CircleAvatar(
            radius: 21,
            backgroundColor: incoming ? c.primary : c.inverseSurface,
            child: Icon(
              activity.icon,
              size: 20,
              color: incoming ? c.onHero : c.accent,
            ),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: c.text,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  activity.subtitle,
                  style: TextStyle(fontSize: 12, color: c.textMuted),
                ),
              ],
            ),
          ),
          Text(
            formatPkr(activity.amount, signed: true),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: incoming ? c.primary : c.text,
            ),
          ),
        ],
      ),
    );
  }
}

/// White pill nav + separate black action button, floating.
class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({
    super.key,
    required this.index,
    required this.onSelect,
    required this.onAction,
  });

  final int index;
  final ValueChanged<int> onSelect;
  final VoidCallback onAction;

  static const _items = [
    (Icons.home_rounded, 'Home'),
    (Icons.people_alt_outlined, 'Payees'),
    (Icons.bar_chart_rounded, 'Insights'),
  ];

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: Space.sm),
          decoration: BoxDecoration(
            color: c.isDark ? c.panel : c.surface,
            border: c.isDark ? Border.all(color: c.line) : null,
            borderRadius: BorderRadius.circular(Radii.md),
            boxShadow: [
              BoxShadow(
                color: c.hero.withValues(alpha: 0.12),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                IconButton(
                  tooltip: _items[i].$2,
                  onPressed: () => onSelect(i),
                  iconSize: 24,
                  icon: Icon(
                    _items[i].$1,
                    color: i == index ? c.text : c.textMuted,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: Space.sm),
        Material(
          color: c.inverseSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Radii.md),
            side: c.isDark ? BorderSide(color: c.line) : BorderSide.none,
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.md),
            onTap: onAction,
            child: SizedBox(
              width: 60,
              height: 60,
              child: Semantics(
                button: true,
                label: 'Scan to pay',
                child: Icon(Icons.qr_code_scanner_rounded, color: c.accent),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

enum ButtonTone { black, yellow, outlineLight }

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.tone = ButtonTone.black,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final ButtonTone tone;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final (bg, fg, border) = switch (tone) {
      ButtonTone.black => (c.cta, c.onCta, null),
      ButtonTone.yellow => (c.accent, c.hero, null),
      ButtonTone.outlineLight => (
          Colors.transparent,
          c.onHero,
          BorderSide(color: c.onHero.withValues(alpha: 0.35)),
        ),
    };
    return SizedBox(
      height: 54,
      width: double.infinity,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          disabledBackgroundColor: bg.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Radii.sm + 2),
            side: border ?? BorderSide.none,
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20),
              const SizedBox(width: Space.sm),
            ],
            Text(label),
          ],
        ),
      ),
    );
  }
}

/// Grey key/value panel (reference: Card info / CVC / Expiry block).
class InfoPanel extends StatelessWidget {
  const InfoPanel({super.key, required this.rows});

  /// (label, value widget)
  final List<(String, Widget)> rows;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.lg,
        vertical: Space.xs,
      ),
      decoration: BoxDecoration(
        color: c.panel,
        borderRadius: BorderRadius.circular(Radii.sm + 2),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) Divider(height: 1, color: c.line),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      rows[i].$1,
                      style: TextStyle(color: c.textMuted, fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  Flexible(
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: DefaultTextStyle.merge(
                        style: TextStyle(
                          color: c.text,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.end,
                        child: rows[i].$2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Labelled tappable picker row.
class FieldTile extends StatelessWidget {
  const FieldTile({
    super.key,
    required this.label,
    required this.value,
    this.placeholder = 'Select',
    this.leading,
    this.trailing,
    required this.onTap,
  });

  final String label;
  final String? value;
  final String placeholder;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label.isNotEmpty) ...[
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: c.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: Space.sm),
        ],
        Material(
          color: c.panel,
          borderRadius: BorderRadius.circular(Radii.sm + 2),
          child: InkWell(
            borderRadius: BorderRadius.circular(Radii.sm + 2),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.lg,
                vertical: Space.md + 2,
              ),
              child: Row(
                children: [
                  if (leading != null) ...[
                    leading!,
                    const SizedBox(width: Space.md),
                  ],
                  Expanded(
                    child: Text(
                      value ?? placeholder,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight:
                            value == null ? FontWeight.w400 : FontWeight.w600,
                        color: value == null ? c.textMuted : c.text,
                      ),
                    ),
                  ),
                  trailing ??
                      Icon(Icons.keyboard_arrow_down_rounded, color: c.text),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Pill segmented control replacing the old radio buttons.
class SegmentedPill extends StatelessWidget {
  const SegmentedPill({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.dark = false,
  });

  final List<String> options;
  final int selected;
  final ValueChanged<int> onChanged;

  /// true when placed on the dark hero.
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final track = dark ? c.onHero.withValues(alpha: 0.1) : c.panel;
    final thumb = dark ? c.accent : c.cta;
    final onThumb = dark ? c.hero : c.onCta;
    final idle = dark ? c.onHeroMuted : c.textMuted;
    return Container(
      padding: const EdgeInsets.all(Space.xs),
      decoration: BoxDecoration(
        color: track,
        borderRadius: BorderRadius.circular(Radii.pill),
      ),
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++)
            Expanded(
              child: Semantics(
                button: true,
                selected: i == selected,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    curve: Curves.easeOut,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: i == selected ? thumb : Colors.transparent,
                      borderRadius: BorderRadius.circular(Radii.pill),
                    ),
                    child: Text(
                      options[i],
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: i == selected ? onThumb : idle,
                      ),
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

/// Section title with optional trailing widget.
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.trailing});
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: c.text,
            ),
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

/// Small pill chip (e.g. "All activity ▾", status chips).
class PillChip extends StatelessWidget {
  const PillChip({
    super.key,
    required this.label,
    this.icon,
    this.background,
    this.foreground,
    this.onTap,
  });

  final String label;
  final IconData? icon;
  final Color? background;
  final Color? foreground;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final fg = foreground ?? c.text;
    return Material(
      color: background ?? c.panel,
      borderRadius: BorderRadius.circular(Radii.pill),
      child: InkWell(
        borderRadius: BorderRadius.circular(Radii.pill),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: Space.md,
            vertical: Space.xs + 2,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: fg,
                  ),
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 2),
                Icon(icon, size: 16, color: fg),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Account card used as the "From"/"Pay from" source.
class AccountCard extends StatelessWidget {
  const AccountCard({super.key, required this.account, required this.onTap});
  final Account account;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Material(
      color: c.inverseSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.md - 4),
        // A hairline keeps the card's edge visible on dark sheets.
        side: c.isDark ? BorderSide(color: c.line) : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(Space.lg),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: [c.primaryDeep, c.inverseSurface, c.inverseSurface],
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: c.accent,
                  borderRadius: BorderRadius.circular(Radii.sm),
                ),
                child: Icon(account.icon, color: c.hero, size: 22),
              ),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${account.title} ${account.masked}',
                      style: TextStyle(color: c.onHeroMuted, fontSize: 12),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formatPkr(account.balance),
                      style: TextStyle(
                        color: c.onHero,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.swap_vert_rounded, color: c.onHeroMuted),
            ],
          ),
        ),
      ),
    );
  }
}

/// Compact dark header for inner screens (back, title, trailing).
class HeroHeader extends StatelessWidget {
  const HeroHeader({
    super.key,
    required this.title,
    this.trailing,
    this.bottom,
  });

  final String title;
  final Widget? trailing;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return GlowHero(
      intensity: 0.6,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.sm,
            Space.xs,
            Space.lg,
            Space.xxl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  BackButton(color: c.onHero),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        color: c.onHero,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (trailing != null) trailing!,
                ],
              ),
              if (bottom != null) ...[
                const SizedBox(height: Space.lg),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: Space.sm),
                  child: bottom!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Bottom sheet list picker returning the selected index.
Future<int?> showPickerSheet(
  BuildContext context, {
  required String title,
  required List<(String, String?)> items,
}) {
  return showModalBottomSheet<int>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      final c = HabibColors.of(ctx);
      return ContentSheet(
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionHeader(title: title),
              const SizedBox(height: Space.sm),
              for (var i = 0; i < items.length; i++)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: c.panel,
                    child: Text(
                      items[i].$1.characters.first,
                      style: TextStyle(
                        color: c.text,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  title: Text(
                    items[i].$1,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: items[i].$2 == null ? null : Text(items[i].$2!),
                  onTap: () => Navigator.of(ctx).pop(i),
                ),
              const SizedBox(height: Space.lg),
            ],
          ),
        ),
      );
    },
  );
}

/// Settings/profile list row: icon tile, title, optional subtitle and a
/// trailing widget (chevron by default).
class MenuRow extends StatelessWidget {
  const MenuRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final fg = destructive ? c.negative : c.text;
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.xs),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: Space.sm),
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
          child: Icon(icon, color: destructive ? c.negative : c.primary),
        ),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.w500, color: fg),
        ),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle!,
                style: TextStyle(fontSize: 12, color: c.textMuted),
              ),
        trailing:
            trailing ?? Icon(Icons.chevron_right_rounded, color: c.textMuted),
        onTap: onTap,
      ),
    );
  }
}
