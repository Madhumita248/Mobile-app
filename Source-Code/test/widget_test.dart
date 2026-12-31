import 'package:flutter_test/flutter_test.dart';
import 'package:gasguard/app.dart';
import 'package:gasguard/core/constants/app_constants.dart';

void main() {
  testWidgets('GasGuard app renders home shell', (tester) async {
    await tester.pumpWidget(const GasGuardApp());

    expect(find.text(AppConstants.appName), findsWidgets);
    expect(find.text(AppConstants.appTagline), findsOneWidget);
  });
}
