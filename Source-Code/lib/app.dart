import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

/// Root widget for the GasGuard application.
class GasGuardApp extends StatelessWidget {
  const GasGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.home,
      routes: AppRoutes.routes,
    );
  }
}
