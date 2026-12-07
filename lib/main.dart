import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_routes.dart';
import 'features/bills/bills_screen.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'features/login/login_screen.dart';
import 'features/transfer/transfer_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  runApp(const HabibApp());
}

class HabibApp extends StatelessWidget {
  const HabibApp({super.key, this.initialRoute = AppRoutes.login});

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AL Habib Mobile',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: initialRoute,
      routes: {
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.home: (_) => const DashboardScreen(),
        AppRoutes.transfer: (_) => const TransferScreen(),
        AppRoutes.bills: (_) => const BillsScreen(),
      },
    );
  }
}
