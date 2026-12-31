import 'package:flutter_test/flutter_test.dart';
import 'package:gasguard/app.dart';
import 'package:gasguard/core/constants/app_constants.dart';
import 'package:gasguard/routes/app_routes.dart';
import 'package:gasguard/screens/main_shell.dart';
import 'package:gasguard/screens/splash/splash_screen.dart';
import 'package:gasguard/screens/welcome/welcome_screen.dart';
import 'package:gasguard/theme/app_colors.dart';
import 'package:gasguard/theme/app_theme.dart';
import 'package:gasguard/widgets/gasguard_logo.dart';
import 'package:gasguard/widgets/safety_illustration.dart';

void main() {
  testWidgets('Splash navigates to welcome screen and Get Started opens main shell', (tester) async {
    await tester.pumpWidget(const GasGuardApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(GasGuardLogo), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);
    expect(
      find.text(AppConstants.appName, findRichText: true),
      findsOneWidget,
    );

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();
    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.byType(SafetyIllustration), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.ensureVisible(find.text('Get Started'));
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.byType(MainShell), findsOneWidget);
  });

  testWidgets('GasGuard shell renders tabs and navigates between screens', (tester) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    expect(find.byType(GasGuardLogoWordmark), findsOneWidget);
    expect(find.byType(GasGuardLogo), findsOneWidget);
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Cylinders'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Safety'), findsOneWidget);

    await tester.tap(find.text('Cylinders'));
    await tester.pumpAndSettle();
    expect(find.text('No Cylinders Added'), findsOneWidget);

    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();
    expect(find.text('No Active Alerts'), findsOneWidget);

    await tester.tap(find.text('Safety'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Center'), findsOneWidget);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Theme Mode'), findsOneWidget);
    expect(find.byType(GasGuardLogo), findsOneWidget);
  });

  testWidgets('Dashboard navigates to usage history screen', (tester) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    await tester.tap(find.byTooltip('Usage History'));
    await tester.pumpAndSettle();
    expect(find.text('No Usage Records Yet'), findsOneWidget);
  });

  test('AppTheme configures navy, teal, orange, and white palette', () {
    final light = AppTheme.light.colorScheme;
    final dark = AppTheme.dark.colorScheme;

    expect(light.primary, AppColors.navy);
    expect(light.secondary, AppColors.teal);
    expect(light.tertiary, AppColors.orange);
    expect(light.surface, AppColors.white);
    expect(dark.secondary, AppColors.teal);
    expect(AppTheme.light.scaffoldBackgroundColor, AppColors.scaffoldLight);
    expect(AppTheme.dark.scaffoldBackgroundColor, AppColors.scaffoldDark);
  });
}
