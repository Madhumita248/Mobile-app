import 'package:flutter_test/flutter_test.dart';
import 'package:gasguard/app.dart';
import 'package:gasguard/core/constants/app_constants.dart';

void main() {
  testWidgets('GasGuard shell renders tabs and navigates between screens', (tester) async {
    await tester.pumpWidget(const GasGuardApp());

    expect(find.text(AppConstants.appName), findsOneWidget);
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
  });

  testWidgets('Dashboard navigates to usage history screen', (tester) async {
    await tester.pumpWidget(const GasGuardApp());

    await tester.tap(find.byTooltip('Usage History'));
    await tester.pumpAndSettle();
    expect(find.text('No Usage Records Yet'), findsOneWidget);
  });
}
