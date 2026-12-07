import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_routes.dart';
import 'features/bills/bills_screen.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'features/login/login_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/transfer/transfer_screen.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';
import 'theme/theme_reveal.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  // Restore the saved theme before the first frame so it paints correctly.
  final themeController = await ThemeController.load();
  runApp(HabibApp(themeController: themeController));
}

class HabibApp extends StatelessWidget {
  const HabibApp({
    super.key,
    required this.themeController,
    this.initialRoute = AppRoutes.login,
  });

  final ThemeController themeController;
  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return ThemeScope(
      controller: themeController,
      child: ListenableBuilder(
        listenable: themeController,
        builder: (context, _) => MaterialApp(
          title: 'AL Habib Mobile',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(HabibColors.light),
          darkTheme: buildAppTheme(HabibColors.dark),
          themeMode: themeController.isDark ? ThemeMode.dark : ThemeMode.light,
          // The circular reveal does the transition; switch instantly.
          themeAnimationDuration: Duration.zero,
          builder: (context, child) =>
              ThemeRevealHost(child: child ?? const SizedBox.shrink()),
          initialRoute: initialRoute,
          routes: {
            AppRoutes.login: (_) => const LoginScreen(),
            AppRoutes.home: (_) => const DashboardScreen(),
            AppRoutes.transfer: (_) => const TransferScreen(),
            AppRoutes.bills: (_) => const BillsScreen(),
            AppRoutes.profile: (_) => const ProfileScreen(),
            AppRoutes.settings: (_) => const SettingsScreen(),
          },
        ),
      ),
    );
  }
}
