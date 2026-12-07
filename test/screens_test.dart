import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:habib_mobile_redesign/app_routes.dart';
import 'package:habib_mobile_redesign/main.dart';
import 'package:habib_mobile_redesign/theme/theme_controller.dart';

HabibApp _app([String initialRoute = AppRoutes.login]) => HabibApp(
      themeController: ThemeController(isDark: false),
      initialRoute: initialRoute,
    );

void _phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(390 * 3, 844 * 3);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('login → alternate login → dashboard', (tester) async {
    _phone(tester);
    await tester.pumpWidget(_app());
    expect(find.text('Log in'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);

    await tester.tap(find.text('Alternate login'));
    await tester.pumpAndSettle();
    expect(find.text('Select login method'), findsOneWidget);

    await tester.tap(find.text('Touch ID'));
    await tester.pumpAndSettle();
    expect(find.text('Available balance'), findsOneWidget);
  });

  testWidgets('dashboard shows balance, actions, activity; hide works', (
    tester,
  ) async {
    _phone(tester);
    await tester.pumpWidget(_app(AppRoutes.home));
    await tester.pumpAndSettle();
    expect(find.text('Transfer'), findsOneWidget);
    expect(find.text('Pay Bills'), findsOneWidget);
    expect(find.text('Recent Activity'), findsOneWidget);
    expect(find.text('K-Electric'), findsOneWidget);

    await tester.tap(find.byTooltip('Hide balance'));
    await tester.pump();
    expect(find.byTooltip('Show balance'), findsOneWidget);
  });

  testWidgets('drawer opens with menu items', (tester) async {
    _phone(tester);
    await tester.pumpWidget(_app(AppRoutes.home));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    expect(find.text('Certificates'), findsOneWidget);
    expect(find.text('ATM / Branch Locator'), findsOneWidget);
    expect(find.text('Log out'), findsOneWidget);
  });

  testWidgets('dashboard → transfer form enables after input', (tester) async {
    _phone(tester);
    await tester.pumpWidget(_app(AppRoutes.home));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Transfer'));
    await tester.pumpAndSettle();
    expect(find.text('Transfer money'), findsOneWidget);

    TextButton transferButton() => tester.widget<TextButton>(
          find.ancestor(
            of: find.text('Transfer'),
            matching: find.byType(TextButton),
          ),
        );
    expect(transferButton().onPressed, isNull);

    await tester.tap(find.text('Select a payee'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ali Raza'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '2500');
    await tester.pump();
    expect(transferButton().onPressed, isNotNull);
  });

  testWidgets('dashboard → pay bills shows bill details', (tester) async {
    _phone(tester);
    await tester.pumpWidget(_app(AppRoutes.home));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pay Bills'));
    await tester.pumpAndSettle();
    expect(find.text('Pay bills'), findsOneWidget);
    expect(find.text('Bill details'), findsOneWidget);
    expect(find.text('Unpaid'), findsOneWidget);
  });

  testWidgets('avatar opens Profile; the sidebar stays closed', (tester) async {
    _phone(tester);
    await tester.pumpWidget(_app(AppRoutes.home));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Open profile'));
    await tester.pumpAndSettle();
    expect(find.text('Personal details'), findsOneWidget);
    expect(find.text('Certificates'), findsNothing);
  });

  testWidgets('Settings dark-mode switch turns on dark theme', (tester) async {
    _phone(tester);
    // Reduce-motion path: the theme flips instantly (no snapshot needed).
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);

    final controller = ThemeController(isDark: false);
    await tester.pumpWidget(
      HabibApp(themeController: controller, initialRoute: AppRoutes.settings),
    );
    await tester.pumpAndSettle();
    expect(find.text('Dark mode'), findsOneWidget);

    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();
    expect(controller.isDark, isTrue);
    final ctx = tester.element(find.text('Dark mode'));
    expect(Theme.of(ctx).brightness, Brightness.dark);
  });
}
