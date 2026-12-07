# AL Habib Mobile — UI redesign (Flutter)

UI concept for the redesigned app, built from the dark-hero banking reference
while keeping the original app's **green / yellow / black** palette.
Mock data only, with no backend; all names and account numbers are placeholders.

## Run
```bash
cd habib_mobile_redesign
flutter create . --platforms=android,ios,web   # generates platform folders once
flutter pub get
flutter run            # or: flutter run -d chrome
flutter test
```
Requires Flutter 3.27 or later.

## Screens
| Route | Screen |
|---|---|
| `/` | Login, plus the **Alternate login** sheet (PIN / Pattern / Touch ID) |
| `/dashboard` | Balance hero, quick actions, accounts, recent activity, floating nav. The avatar or menu icon opens the **side menu** |
| `/transfer` | Transfer money: Existing payee / My accounts, big amount input, Now / Later |
| `/bills` | Pay bills: biller, consumer no., bill details panel, pay-from card |
| `/profile` | Profile: opened by tapping the avatar on the dashboard (☰ opens the side menu) |
| `/settings` | Settings: **Dark mode** toggle with a circular theme reveal, plus security and notification rows |

## Dark mode
The theme follows the phone's dark/light setting on first launch. After you flip the
**Settings → Dark mode** switch, the app remembers your choice (`shared_preferences`).
Switching plays a **circular theme reveal**: the app snapshots the screen, switches
the theme underneath, and grows a circular hole from the switch so the new theme spreads
outward (`lib/theme/theme_reveal.dart`). With the phone's *reduce motion* setting on,
it switches instantly.

## Structure
```
lib/theme/      tokens.dart (palette, spacing, radii) + app_theme.dart (HabibColors extension)
lib/ui/         GlowHero, BalanceText, QuickActionTile, ContentSheet, FloatingNavBar,
                PrimaryButton, InfoPanel, FieldTile, SegmentedPill, AccountCard, HeroHeader …
lib/data/       mock_data.dart
lib/features/   login, dashboard, menu, transfer, bills
```

## To do before production
- `assets/images/bank_crest.png` is cropped from a screenshot (172 px). Swap in the official high-res crest at the same path for production.
- Bundle "Inter Tight" (or the brand font) in `assets/fonts` and set `fontFamily` in `app_theme.dart`.

## APK builds
Every push to `main` runs `.github/workflows/build-apk.yml`. It generates the
Android project, analyzes, runs the tests and builds a release APK (signed with
the debug key, so it's fine for testing and not for the Play Store). Download it from the
workflow run's **Artifacts** section (`habib-mobile-redesign-apk`).
