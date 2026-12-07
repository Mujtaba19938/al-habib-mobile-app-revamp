import 'package:flutter/material.dart';

import '../../app_routes.dart';
import '../../theme/app_theme.dart';
import '../../ui/widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _user = TextEditingController();
  final _pass = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _user.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _login() => Navigator.of(context).pushReplacementNamed(AppRoutes.home);

  Future<void> _alternateLogin() async {
    final go = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const AlternateLoginSheet(),
    );
    if (go == true && mounted) _login();
  }

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Scaffold(
      body: GlowHero(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: Space.xxl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: Space.xxl),
                const _Wordmark(),
                const SizedBox(height: Space.xxxl * 3),
                Text(
                  'Banking that\nkeeps up with you',
                  style: TextStyle(
                    color: c.onHero,
                    fontSize: 36,
                    height: 1.1,
                    letterSpacing: -1,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: Space.md),
                Text(
                  'Transfers, bills and balances. Fast, secure and '
                  'all in one place.',
                  style: TextStyle(
                    color: c.onHeroMuted,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: Space.xxl),
                _GlassField(
                  controller: _user,
                  hint: 'Username',
                  icon: Icons.person_outline_rounded,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: Space.md),
                _GlassField(
                  controller: _pass,
                  hint: 'Password',
                  icon: Icons.lock_outline_rounded,
                  obscure: _obscure,
                  onSubmitted: (_) => _login(),
                  suffix: IconButton(
                    tooltip: _obscure ? 'Show password' : 'Hide password',
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: Icon(
                      _obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: c.onHeroMuted,
                    ),
                  ),
                ),
                const SizedBox(height: Space.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: _LinkText('Forgot username?', onTap: () {}),
                    ),
                    Flexible(
                      child: _LinkText('Forgot password?', onTap: () {}),
                    ),
                  ],
                ),
                const SizedBox(height: Space.lg),
                PrimaryButton(
                  label: 'Log in',
                  tone: ButtonTone.yellow,
                  onPressed: _login,
                ),
                const SizedBox(height: Space.md),
                PrimaryButton(
                  label: 'Alternate login',
                  icon: Icons.fingerprint_rounded,
                  tone: ButtonTone.outlineLight,
                  onPressed: _alternateLogin,
                ),
                const SizedBox(height: Space.lg),
                Center(
                  child: Text.rich(
                    TextSpan(
                      text: 'Not registered yet? ',
                      style: TextStyle(color: c.onHeroMuted, fontSize: 14),
                      children: [
                        TextSpan(
                          text: 'Register now',
                          style: TextStyle(
                            color: c.accent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: Space.xl),
                const _UtilityPills(),
                const SizedBox(height: Space.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Wordmark extends StatelessWidget {
  const _Wordmark();

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          padding: const EdgeInsets.all(Space.xs),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: BorderRadius.circular(Radii.sm),
          ),
          child: Image.asset(
            'assets/images/bank_crest.png',
            fit: BoxFit.contain,
            filterQuality: FilterQuality.medium,
            semanticLabel: 'Bank AL Habib crest',
          ),
        ),
        const SizedBox(width: Space.md),
        Text.rich(
          TextSpan(
            style: TextStyle(color: c.onHero, fontSize: 17),
            children: [
              const TextSpan(text: 'AL Habib '),
              TextSpan(
                text: 'MOBILE',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: c.accent,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GlassField extends StatelessWidget {
  const _GlassField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.suffix,
    this.textInputAction = TextInputAction.done,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final Widget? suffix;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(Radii.sm + 2),
      borderSide: BorderSide(color: c.onHero.withValues(alpha: 0.12)),
    );
    return TextField(
      controller: controller,
      obscureText: obscure,
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      style: TextStyle(color: c.onHero, fontSize: 15),
      cursorColor: c.accent,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: c.onHeroMuted),
        prefixIcon: Icon(icon, color: c.onHeroMuted),
        suffixIcon: suffix,
        filled: true,
        fillColor: c.onHero.withValues(alpha: 0.08),
        enabledBorder: border,
        border: border,
        focusedBorder: border.copyWith(borderSide: BorderSide(color: c.accent)),
        contentPadding: const EdgeInsets.symmetric(vertical: Space.lg),
      ),
    );
  }
}

class _LinkText extends StatelessWidget {
  const _LinkText(this.text, {required this.onTap});
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: c.onHeroMuted,
        padding: const EdgeInsets.symmetric(horizontal: Space.xs),
        textStyle: const TextStyle(fontSize: 13),
      ),
      child: Text(text),
    );
  }
}

class _UtilityPills extends StatelessWidget {
  const _UtilityPills();

  static const _items = [
    (Icons.shield_outlined, 'Security tips'),
    (Icons.headset_mic_outlined, 'Contact us'),
    (Icons.add_card_outlined, 'Open account'),
    (Icons.menu_book_outlined, 'User guide'),
    (Icons.help_outline_rounded, 'FAQs'),
  ];

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    // Wrap (not a horizontal scroller) so every pill is fully visible and
    // its height follows the text size.
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: Space.sm,
      runSpacing: Space.sm,
      children: [
        for (var i = 0; i < _items.length; i++)
          PillChip(
            label: _items[i].$2,
            background: i == 2 ? c.primary : c.onHero.withValues(alpha: 0.1),
            foreground: c.onHero,
            onTap: () {},
          ),
      ],
    );
  }
}

/// PIN / Pattern / Touch ID chooser.
class AlternateLoginSheet extends StatelessWidget {
  const AlternateLoginSheet({super.key});

  static const _methods = [
    (Icons.pin_outlined, 'PIN'),
    (Icons.pattern_rounded, 'Pattern'),
    (Icons.fingerprint_rounded, 'Touch ID'),
  ];

  @override
  Widget build(BuildContext context) {
    final c = HabibColors.of(context);
    return ContentSheet(
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(title: 'Select login method'),
            const SizedBox(height: Space.xs),
            Text(
              'Sign in faster with a method you set up earlier.',
              style: TextStyle(color: c.textMuted, fontSize: 13),
            ),
            const SizedBox(height: Space.xl),
            Row(
              children: [
                for (var i = 0; i < _methods.length; i++) ...[
                  if (i > 0) const SizedBox(width: Space.md),
                  Expanded(
                    child: Material(
                      color: i == 2 ? c.inverseSurface : c.panel,
                      borderRadius: BorderRadius.circular(Radii.md - 4),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(Radii.md - 4),
                        onTap: () => Navigator.of(context).pop(true),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: Space.xl,
                          ),
                          child: Column(
                            children: [
                              Icon(
                                _methods[i].$1,
                                size: 30,
                                color: i == 2 ? c.accent : c.primary,
                              ),
                              const SizedBox(height: Space.sm),
                              Text(
                                _methods[i].$2,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: i == 2 ? c.onHero : c.text,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: Space.xxl),
          ],
        ),
      ),
    );
  }
}
