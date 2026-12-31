import 'package:material_ui/material_ui.dart';

import 'core/constants/app_constants.dart';
import 'providers/app_state.dart';
import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

/// Root widget for the GasGuard application.
class GasGuardApp extends StatefulWidget {
  const GasGuardApp({
    super.key,
    this.appState,
    this.initialRoute = AppRoutes.splash,
  });

  final AppState? appState;
  final String initialRoute;

  @override
  State<GasGuardApp> createState() => _GasGuardAppState();
}

class _GasGuardAppState extends State<GasGuardApp> {
  late final AppState _appState;
  late final bool _ownsAppState;

  @override
  void initState() {
    super.initState();
    _ownsAppState = widget.appState == null;
    _appState = widget.appState ?? AppState();
  }

  @override
  void dispose() {
    if (_ownsAppState) {
      _appState.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) {
        return MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _appState.themeMode,
          initialRoute: widget.initialRoute,
          routes: AppRoutes.buildRoutes(_appState),
        );
      },
    );
  }
}
