import 'package:material_ui/material_ui.dart';

import '../screens/home_screen.dart';

/// Named route identifiers and route builder registry for GasGuard.
abstract final class AppRoutes {
  static const String home = '/';

  static Map<String, WidgetBuilder> get routes => {
        home: (_) => const HomeScreen(),
      };
}
