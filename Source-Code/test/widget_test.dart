import 'package:flutter_test/flutter_test.dart';
import 'package:gasguard/app.dart';
import 'package:gasguard/core/constants/app_constants.dart';
import 'package:gasguard/models/app_language.dart';
import 'package:gasguard/models/audience_safety_guide.dart';
import 'package:gasguard/models/emergency_contact.dart';
import 'package:gasguard/models/emergency_dos_donts.dart';
import 'package:gasguard/models/emergency_scenario.dart';
import 'package:gasguard/models/emergency_step.dart';
import 'package:gasguard/models/gas_leak_cause.dart';
import 'package:gasguard/models/gas_myth.dart';
import 'package:gasguard/models/gas_safety_quiz.dart';
import 'package:gasguard/models/gas_type_info.dart';
import 'package:gasguard/models/knowledge_badge.dart';
import 'package:gasguard/models/learning_module.dart';
import 'package:gasguard/models/prevention_tip.dart';
import 'package:gasguard/models/quick_reference.dart';
import 'package:gasguard/models/safety_checklist_item.dart';
import 'package:gasguard/models/safety_topic.dart';
import 'package:gasguard/models/user_preferences.dart';
import 'package:gasguard/models/user_profile.dart';
import 'package:gasguard/models/warning_sign.dart';
import 'package:gasguard/routes/app_routes.dart';
import 'package:gasguard/screens/auth/login_screen.dart';
import 'package:gasguard/screens/auth/registration_screen.dart';
import 'package:gasguard/screens/main_shell.dart';
import 'package:gasguard/screens/splash/splash_screen.dart';
import 'package:gasguard/screens/welcome/welcome_screen.dart';
import 'package:gasguard/theme/app_colors.dart';
import 'package:gasguard/theme/app_theme.dart';
import 'package:gasguard/utils/validators.dart';
import 'package:gasguard/widgets/gasguard_logo.dart';
import 'package:gasguard/widgets/safety_illustration.dart';
import 'package:gasguard/widgets/warning_sign_illustration.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
    'Splash navigates to welcome screen and Get Started opens registration',
    (tester) async {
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
      expect(find.byType(RegistrationScreen), findsOneWidget);
    },
  );

  testWidgets('Registration validates fields and submits to main shell', (
    tester,
  ) async {
    await tester.pumpWidget(
      const GasGuardApp(initialRoute: AppRoutes.register),
    );

    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Mobile Number'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);

    final submitButton = find.widgetWithText(FilledButton, 'Create Account');
    await tester.ensureVisible(submitButton);
    await tester.pumpAndSettle();
    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(find.text('Please enter your full name.'), findsOneWidget);
    expect(find.text('Please enter your email address.'), findsOneWidget);
    expect(find.text('Please enter your mobile number.'), findsOneWidget);
    expect(find.text('Please create a password.'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Madhumita',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'madhu@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mobile Number'),
      '9876543210',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'SafeGas123',
    );

    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(find.byTooltip('Hide password'), findsOneWidget);

    await tester.ensureVisible(submitButton);
    await tester.pumpAndSettle();
    await tester.tap(submitButton);
    await tester.pumpAndSettle();
    expect(find.byType(MainShell), findsOneWidget);
  });

  testWidgets(
    'Login validates fields, handles forgot password, and opens main shell',
    (tester) async {
      await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.login));

      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.text('Email Address'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);
      expect(find.text('Forgot Password?'), findsOneWidget);

      final signInButton = find.widgetWithText(FilledButton, 'Sign In');
      await tester.ensureVisible(signInButton);
      await tester.pumpAndSettle();
      await tester.tap(signInButton);
      await tester.pumpAndSettle();

      expect(find.text('Please enter your email address.'), findsOneWidget);
      expect(find.text('Please enter your password.'), findsOneWidget);

      // Forgot Password dialog flow
      await tester.tap(find.text('Forgot Password?'));
      await tester.pumpAndSettle();
      expect(find.text('Reset Password'), findsOneWidget);
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextFormField),
        ),
        'madhu@example.com',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Send Reset Link'));
      await tester.pumpAndSettle();
      expect(find.textContaining('madhu@example.com'), findsOneWidget);

      // Valid sign-in
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email Address'),
        'madhu@example.com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Password'),
        'anypass',
      );
      await tester.tap(find.byTooltip('Show password'));
      await tester.pump();
      expect(find.byTooltip('Hide password'), findsOneWidget);

      await tester.ensureVisible(signInButton);
      await tester.pumpAndSettle();
      await tester.tap(signInButton);
      await tester.pumpAndSettle();
      expect(find.byType(MainShell), findsOneWidget);
    },
  );

  test('Validators reject invalid registration values', () {
    expect(Validators.name('A'), isNotNull);
    expect(Validators.name('Madhumita'), isNull);
    expect(Validators.email('not-an-email'), isNotNull);
    expect(Validators.email('madhu@example.com'), isNull);
    expect(Validators.mobile('12345'), isNotNull);
    expect(Validators.mobile('+91 98765 43210'), isNull);
    expect(Validators.password('short'), isNotNull);
    expect(Validators.password('abcdefgh'), isNotNull);
    expect(Validators.password('SafeGas123'), isNull);
    expect(Validators.loginPassword(''), isNotNull);
    expect(Validators.loginPassword('secret'), isNull);
  });

  testWidgets('GasGuard shell renders Home, Learn, Quiz, and Profile tabs', (
    tester,
  ) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    expect(find.byType(GasGuardLogoWordmark), findsOneWidget);
    expect(find.byType(GasGuardLogo), findsOneWidget);
    final navBar = find.byType(NavigationBar);
    expect(
      find.descendant(of: navBar, matching: find.text('Home')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navBar, matching: find.text('Learn')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navBar, matching: find.text('Quiz')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: navBar, matching: find.text('Profile')),
      findsOneWidget,
    );

    await tester.tap(find.descendant(of: navBar, matching: find.text('Learn')));
    await tester.pumpAndSettle();
    expect(find.text('Safety Learning Hub'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Quiz')));
    await tester.pumpAndSettle();
    expect(find.text('Gas Safety Quizzes'), findsOneWidget);

    await tester.tap(
      find.descendant(of: navBar, matching: find.text('Profile')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Personal Information'), findsOneWidget);

    await tester.tap(find.descendant(of: navBar, matching: find.text('Home')));
    await tester.pumpAndSettle();
    expect(find.text('Quick Access'), findsOneWidget);

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Theme Mode'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byType(GasGuardLogo),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.byType(GasGuardLogo), findsOneWidget);
  });

  testWidgets('Dashboard navigates to usage history screen', (tester) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    await tester.tap(find.byTooltip('Usage History'));
    await tester.pumpAndSettle();
    expect(find.text('No Usage Records Yet'), findsOneWidget);
  });

  testWidgets('Profile screen displays and updates user information', (
    tester,
  ) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Profile'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Personal Information'), findsOneWidget);
    expect(find.text('GasGuard Member'), findsWidgets);

    final editButton = find.widgetWithText(FilledButton, 'Edit Profile');
    await tester.ensureVisible(editButton);
    await tester.pumpAndSettle();
    await tester.tap(editButton);
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'Madhumita R',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'madhu@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mobile Number'),
      '9876543210',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Home Address'),
      '42 Lake Road, Chennai',
    );

    final saveButton = find.widgetWithText(FilledButton, 'Save Changes');
    await tester.ensureVisible(saveButton);
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Profile updated.'), findsOneWidget);
    expect(find.text('Madhumita R'), findsWidgets);
    expect(find.text('MR'), findsOneWidget);
    expect(find.text('9876543210'), findsOneWidget);
    expect(find.text('42 Lake Road, Chennai'), findsOneWidget);
  });

  test('UserProfile computes initials and copies fields cleanly', () {
    const empty = UserProfile();
    expect(empty.initials, 'GG');

    const single = UserProfile(name: 'Madhumita');
    expect(single.initials, 'M');

    final updated = single.copyWith(name: 'Madhumita R', householdSize: 5);
    expect(updated.initials, 'MR');
    expect(updated.householdSize, 5);
  });

  testWidgets(
    'Preferences screen updates user category and gas usage settings',
    (tester) async {
      await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

      await tester.tap(find.byTooltip('Settings'));
      await tester.pumpAndSettle();
      expect(find.text('Gas Preferences'), findsOneWidget);
      expect(find.text('Household • LPG • Moderate'), findsOneWidget);

      await tester.tap(find.text('Gas Preferences'));
      await tester.pumpAndSettle();
      expect(find.text('Usage Profile Summary'), findsOneWidget);

      await tester.tap(find.text('Commercial'));
      await tester.pumpAndSettle();
      expect(find.text('Commercial • LPG • Moderate'), findsOneWidget);

      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('Heavy'),
        250,
        scrollable: scrollable,
      );
      await tester.ensureVisible(find.text('Heavy'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Heavy'));
      await tester.pumpAndSettle();

      final saveButton = find.widgetWithText(FilledButton, 'Save Preferences');
      await tester.scrollUntilVisible(saveButton, 250, scrollable: scrollable);
      await tester.ensureVisible(saveButton);
      await tester.pumpAndSettle();
      await tester.tap(saveButton);
      await tester.pumpAndSettle();

      expect(find.text('Preferences saved.'), findsOneWidget);
      expect(find.text('Commercial • LPG • Heavy'), findsOneWidget);
    },
  );

  test('UserPreferences computes cylinder estimates and copies fields', () {
    const defaults = UserPreferences();
    expect(defaults.category, UserCategory.household);
    expect(defaults.usesCylinders, isTrue);
    expect(defaults.formattedCylinderSize, '14.2 kg');
    expect(defaults.estimatedDaysPerCylinder, 32);

    final commercialPng = defaults.copyWith(
      category: UserCategory.commercial,
      gasType: GasType.png,
      usageFrequency: UsageFrequency.heavy,
    );
    expect(commercialPng.usesCylinders, isFalse);
    expect(commercialPng.summary, 'Commercial • PNG • Heavy');
  });

  testWidgets(
    'Dashboard renders quick access cards, filters safety topics, and opens details',
    (tester) async {
      await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

      expect(find.text('System Status: Safe'), findsOneWidget);
      expect(find.text('Quick Access'), findsOneWidget);
      expect(find.text('Usage History'), findsOneWidget);
      expect(find.text('Preferences'), findsOneWidget);
      expect(find.text('My Profile'), findsOneWidget);

      final scrollable = find.byType(Scrollable).first;
      final essentialChip = find.widgetWithText(ChoiceChip, 'Essential');
      await tester.scrollUntilVisible(
        essentialChip,
        200,
        scrollable: scrollable,
      );
      await tester.ensureVisible(essentialChip);
      await tester.pumpAndSettle();
      await tester.tap(essentialChip);
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Safety Topics'),
        -150,
        scrollable: scrollable,
      );
      expect(find.text('3 guides'), findsOneWidget);

      await tester.ensureVisible(find.text('Detecting Gas Leaks'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Detecting Gas Leaks'));
      await tester.pumpAndSettle();
      expect(find.text('Got It'), findsOneWidget);

      await tester.tap(find.text('Got It'));
      await tester.pumpAndSettle();
      expect(find.text('Got It'), findsNothing);
    },
  );

  testWidgets(
    'Learn library searches, filters, opens detail, and tracks progress',
    (tester) async {
      await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Learn'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Safety Learning Hub'), findsOneWidget);
      expect(find.text('0 of 8 completed'), findsOneWidget);

      final searchInput = find.byType(TextField);
      await tester.scrollUntilVisible(
        searchInput,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(searchInput);
      await tester.pumpAndSettle();
      await tester.enterText(searchInput, 'carbon');
      await tester.pumpAndSettle();
      expect(find.text('1 topic'), findsOneWidget);
      expect(find.text('Carbon Monoxide Risks'), findsOneWidget);

      final learnScroll = find.byType(Scrollable).first;
      final coCard = find.text('Carbon Monoxide Risks');
      await tester.scrollUntilVisible(coCard, 200, scrollable: learnScroll);
      await tester.ensureVisible(coCard);
      await tester.pumpAndSettle();
      await tester.tap(coCard);
      await tester.pumpAndSettle();
      expect(find.text('Key Takeaway'), findsOneWidget);

      final scrollable = find.byType(Scrollable).last;
      await tester.scrollUntilVisible(
        find.text("Do's"),
        250,
        scrollable: scrollable,
      );
      expect(find.text("Do's"), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text("Don'ts"),
        250,
        scrollable: scrollable,
      );
      expect(find.text("Don'ts"), findsOneWidget);

      final markComplete = find.widgetWithText(
        FilledButton,
        'Mark as Completed',
      );
      await tester.scrollUntilVisible(
        markComplete,
        300,
        scrollable: scrollable,
      );
      await tester.ensureVisible(markComplete);
      await tester.pumpAndSettle();
      await tester.tap(markComplete);
      await tester.pumpAndSettle();

      expect(find.text('Completed — Mark Unread'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('1 of 8 completed'),
        -200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('1 of 8 completed'), findsOneWidget);

      final searchField = find.byType(TextField);
      await tester.scrollUntilVisible(
        searchField,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(searchField);
      await tester.pumpAndSettle();
      await tester.enterText(searchField, 'zzznomatch');
      await tester.pumpAndSettle();
      expect(find.text('No Matching Topics'), findsOneWidget);

      final clearFiltersButton = find.widgetWithText(
        OutlinedButton,
        'Clear Filters',
      );
      await tester.scrollUntilVisible(
        clearFiltersButton,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(clearFiltersButton);
      await tester.pumpAndSettle();
      await tester.tap(clearFiltersButton);
      await tester.pumpAndSettle();
      expect(find.text('8 topics'), findsOneWidget);
    },
  );

  test('Safety topics catalog has complete actionable steps and metadata', () {
    expect(kSafetyTopics.length, 8);
    for (final topic in kSafetyTopics) {
      expect(topic.id, isNotEmpty);
      expect(topic.title, isNotEmpty);
      expect(topic.readTimeMinutes, greaterThan(0));
      expect(topic.steps, isNotEmpty);
      expect(topic.keyTakeaway, isNotEmpty);
      expect(topic.dos, isNotEmpty);
      expect(topic.donts, isNotEmpty);
    }
    expect(kSafetyTopics.first.matchesQuery('leak'), isTrue);
    expect(kSafetyTopics.first.matchesQuery('zzznomatch'), isFalse);
  });

  testWidgets('Gas Types guide opens from Learn and expands PNG profile', (
    tester,
  ) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Learn'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Gas Types Guide'));
    await tester.pumpAndSettle();

    expect(find.text('Know Your Gas'), findsOneWidget);
    expect(find.text('Quick Comparison'), findsOneWidget);
    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.textContaining('Propane'),
      250,
      scrollable: scrollable,
    );
    expect(find.textContaining('Propane'), findsOneWidget);

    final pngHeader = find.text('PNG — Piped Natural Gas');
    await tester.scrollUntilVisible(pngHeader, 250, scrollable: scrollable);
    await tester.ensureVisible(pngHeader);
    await tester.pumpAndSettle();
    await tester.tap(pngHeader);
    await tester.pumpAndSettle();

    expect(find.text('Primarily Methane (CH4)'), findsOneWidget);
  });

  test('Gas types catalog covers LPG, PNG, CNG, Biogas, and CO', () {
    final codes = kGasTypeGuides.map((g) => g.code).toSet();
    expect(codes, containsAll(['LPG', 'PNG', 'CNG', 'Biogas', 'CO']));
    for (final gas in kGasTypeGuides) {
      expect(gas.composition, isNotEmpty);
      expect(gas.odor, isNotEmpty);
      expect(gas.safetyNotes, isNotEmpty);
      expect(gas.emergencyAction, isNotEmpty);
    }
    expect(
      kGasTypeGuides.firstWhere((g) => g.code == 'LPG').density,
      GasDensity.heavierThanAir,
    );
    expect(
      kGasTypeGuides.firstWhere((g) => g.code == 'PNG').density,
      GasDensity.lighterThanAir,
    );
    expect(
      kGasTypeGuides.firstWhere((g) => g.code == 'CO').isHazardOnly,
      isTrue,
    );
  });

  testWidgets(
    'Causes of Gas Leaks opens from Learn and filters by risk level',
    (tester) async {
      await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Learn'),
        ),
      );
      await tester.pumpAndSettle();

      final causesTile = find.text('Causes of Gas Leaks');
      await tester.scrollUntilVisible(
        causesTile,
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(causesTile);
      await tester.pumpAndSettle();
      await tester.tap(causesTile);
      await tester.pumpAndSettle();

      expect(find.text('Understand Leak Risks'), findsOneWidget);
      expect(find.text('8 causes'), findsOneWidget);

      final highChip = find.widgetWithText(ChoiceChip, 'High Risk');
      await tester.ensureVisible(highChip);
      await tester.pumpAndSettle();
      await tester.tap(highChip);
      await tester.pumpAndSettle();

      expect(find.text('5 causes'), findsOneWidget);
      expect(find.text('Worn or Cracked Gas Hose'), findsOneWidget);
    },
  );

  test('Gas leak causes catalog has complete warnings and prevention tips', () {
    expect(kGasLeakCauses.length, 8);
    for (final cause in kGasLeakCauses) {
      expect(cause.id, isNotEmpty);
      expect(cause.title, isNotEmpty);
      expect(cause.summary, isNotEmpty);
      expect(cause.warningSign, isNotEmpty);
      expect(cause.preventionTip, isNotEmpty);
    }
    expect(
      kGasLeakCauses.where((c) => c.riskLevel == LeakRiskLevel.high).length,
      5,
    );
  });

  testWidgets('Warning Signs opens from Learn with illustrations and filters', (
    tester,
  ) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Learn'),
      ),
    );
    await tester.pumpAndSettle();

    final signsTile = find.text('Warning Signs');
    await tester.scrollUntilVisible(
      signsTile,
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(signsTile);
    await tester.pumpAndSettle();
    await tester.tap(signsTile);
    await tester.pumpAndSettle();

    expect(find.text('Spot the Signs Early'), findsOneWidget);
    expect(find.text('6 signs'), findsOneWidget);
    expect(find.byType(WarningSignIllustration), findsWidgets);

    final immediateChip = find.widgetWithText(ChoiceChip, 'Immediate Action');
    await tester.ensureVisible(immediateChip);
    await tester.pumpAndSettle();
    await tester.tap(immediateChip);
    await tester.pumpAndSettle();

    expect(find.text('4 signs'), findsOneWidget);
    expect(find.text('Rotten-Egg or Sulfur Odor'), findsOneWidget);
  });

  test('Warning signs catalog covers all 6 distinct visual scenes', () {
    expect(kGasWarningSigns.length, 6);
    final visuals = kGasWarningSigns.map((s) => s.visual).toSet();
    expect(visuals.length, WarningSignVisual.values.length);
    for (final sign in kGasWarningSigns) {
      expect(sign.title, isNotEmpty);
      expect(sign.explanation, isNotEmpty);
      expect(sign.whatToDo, isNotEmpty);
    }
  });

  testWidgets(
    'Prevention Guide checks off tips, filters categories, and resets',
    (tester) async {
      await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Learn'),
        ),
      );
      await tester.pumpAndSettle();

      final guideTile = find.text('Prevention Guide');
      await tester.scrollUntilVisible(
        guideTile,
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(guideTile);
      await tester.pumpAndSettle();
      await tester.tap(guideTile);
      await tester.pumpAndSettle();

      expect(find.text('Prevent Leaks First'), findsOneWidget);
      expect(find.text('0 of 12 done'), findsOneWidget);

      final scrollable = find.byType(Scrollable).first;
      final firstTip = find.text('Turn off the regulator at night');
      await tester.scrollUntilVisible(firstTip, 200, scrollable: scrollable);
      await tester.ensureVisible(firstTip);
      await tester.pumpAndSettle();
      await tester.tap(firstTip);
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('1 of 12 done'),
        -200,
        scrollable: scrollable,
      );
      expect(find.text('1 of 12 done'), findsOneWidget);

      final dailyChip = find.widgetWithText(ChoiceChip, 'Daily Habits');
      await tester.scrollUntilVisible(dailyChip, 200, scrollable: scrollable);
      await tester.ensureVisible(dailyChip);
      await tester.pumpAndSettle();
      await tester.tap(dailyChip);
      await tester.pumpAndSettle();
      expect(find.text('3 tips'), findsOneWidget);

      await tester.tap(find.byTooltip('Reset checklist'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('0 of 12 done'),
        -200,
        scrollable: scrollable,
      );
      expect(find.text('0 of 12 done'), findsOneWidget);
    },
  );

  test('Prevention tips catalog covers all four categories evenly', () {
    expect(kPreventionTips.length, 12);
    for (final category in PreventionCategory.values) {
      expect(kPreventionTips.where((t) => t.category == category).length, 3);
    }
  });

  testWidgets('Myth vs Reality reveals facts, scores guesses, and resets', (
    tester,
  ) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Learn'),
      ),
    );
    await tester.pumpAndSettle();

    final mythTile = find.text('Myth vs Reality');
    await tester.scrollUntilVisible(
      mythTile,
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(mythTile);
    await tester.pumpAndSettle();
    await tester.tap(mythTile);
    await tester.pumpAndSettle();

    expect(find.text('Bust Gas Myths'), findsOneWidget);
    expect(find.text('0 of 8 revealed'), findsOneWidget);

    final mythButton = find.widgetWithText(OutlinedButton, 'Myth').first;
    await tester.ensureVisible(mythButton);
    await tester.pumpAndSettle();
    await tester.tap(mythButton);
    await tester.pumpAndSettle();

    expect(find.text('Correct! This is a MYTH.'), findsOneWidget);
    final scrollable = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('1 of 8 revealed'),
      -200,
      scrollable: scrollable,
    );
    expect(find.text('1 of 8 revealed'), findsOneWidget);
    expect(find.text('1 correct'), findsOneWidget);

    final emergencyChip = find.widgetWithText(ChoiceChip, 'Emergency');
    await tester.scrollUntilVisible(emergencyChip, 200, scrollable: scrollable);
    await tester.ensureVisible(emergencyChip);
    await tester.pumpAndSettle();
    await tester.tap(emergencyChip);
    await tester.pumpAndSettle();
    expect(find.text('2 cards'), findsOneWidget);

    await tester.tap(find.byTooltip('Reset cards'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('0 of 8 revealed'),
      -200,
      scrollable: scrollable,
    );
    expect(find.text('0 of 8 revealed'), findsOneWidget);
  });

  test('Gas myths catalog balances myths and realities across categories', () {
    expect(kGasMyths.length, 8);
    expect(kGasMyths.where((m) => m.isMyth).length, 4);
    expect(kGasMyths.where((m) => !m.isMyth).length, 4);
    for (final myth in kGasMyths) {
      expect(myth.statement, isNotEmpty);
      expect(myth.reality, isNotEmpty);
    }
  });

  testWidgets(
    'Learning Modules filters, plays lessons, checks answers, and tracks progress',
    (tester) async {
      await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Learn'),
        ),
      );
      await tester.pumpAndSettle();

      final modulesTile = find.text('Learning Modules');
      await tester.scrollUntilVisible(
        modulesTile,
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(modulesTile);
      await tester.pumpAndSettle();
      await tester.tap(modulesTile);
      await tester.pumpAndSettle();

      expect(find.text('Short Interactive Courses'), findsOneWidget);
      expect(find.text('0 of 12 lessons completed'), findsOneWidget);

      final beginnerChip = find.widgetWithText(ChoiceChip, 'Beginner');
      await tester.ensureVisible(beginnerChip);
      await tester.pumpAndSettle();
      await tester.tap(beginnerChip);
      await tester.pumpAndSettle();
      expect(find.text('1 module'), findsOneWidget);

      final moduleCard = find.text('Gas Basics & Properties');
      await tester.ensureVisible(moduleCard);
      await tester.pumpAndSettle();
      await tester.tap(moduleCard);
      await tester.pumpAndSettle();

      expect(find.text('Lesson 1 of 3'), findsOneWidget);
      expect(find.text('LPG vs PNG Supply'), findsOneWidget);

      final playerScroll = find.byType(Scrollable).first;
      final answerOption = find.text('Underground metered pipelines');
      await tester.scrollUntilVisible(
        answerOption,
        250,
        scrollable: playerScroll,
      );
      await tester.ensureVisible(answerOption);
      await tester.pumpAndSettle();
      await tester.tap(answerOption);
      await tester.pumpAndSettle();
      expect(find.textContaining('Correct!'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Next Lesson'));
      await tester.pumpAndSettle();
      expect(find.text('Lesson 2 of 3'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Next Lesson'));
      await tester.pumpAndSettle();
      expect(find.text('Lesson 3 of 3'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Finish Module'));
      await tester.pumpAndSettle();
      expect(find.text('Module Completed!'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Back to Modules'));
      await tester.pumpAndSettle();
      expect(find.text('3 of 12 lessons completed'), findsOneWidget);
      expect(find.text('Completed'), findsOneWidget);
    },
  );

  test('Learning modules catalog has valid lessons and quick checks', () {
    expect(kLearningModules.length, 4);
    for (final module in kLearningModules) {
      expect(module.lessons, isNotEmpty);
      expect(module.durationMinutes, greaterThan(0));
      for (final lesson in module.lessons) {
        expect(lesson.title, isNotEmpty);
        expect(lesson.body, isNotEmpty);
        expect(lesson.keyPoint, isNotEmpty);
        expect(lesson.options.length, greaterThanOrEqualTo(2));
        expect(
          lesson.correctIndex,
          inInclusiveRange(0, lesson.options.length - 1),
        );
      }
    }
  });

  testWidgets(
    'Special Awareness switches audiences, toggles large text, and checks readiness',
    (tester) async {
      await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('Learn'),
        ),
      );
      await tester.pumpAndSettle();

      final specialTile = find.text('Special Awareness');
      await tester.scrollUntilVisible(
        specialTile,
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(specialTile);
      await tester.pumpAndSettle();
      await tester.tap(specialTile);
      await tester.pumpAndSettle();

      expect(find.text('Gas Safety for Kids'), findsOneWidget);

      await tester.tap(find.byTooltip('Large text size'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Standard text size'), findsOneWidget);

      final elderlyChip = find.widgetWithText(ChoiceChip, 'Elderly');
      await tester.ensureVisible(elderlyChip);
      await tester.pumpAndSettle();
      await tester.tap(elderlyChip);
      await tester.pumpAndSettle();
      expect(find.text('Safe & Simple Kitchen Guide'), findsOneWidget);

      final workplaceChip = find.widgetWithText(ChoiceChip, 'Workplaces');
      await tester.ensureVisible(workplaceChip);
      await tester.pumpAndSettle();
      await tester.tap(workplaceChip);
      await tester.pumpAndSettle();
      expect(find.text('Workplace & Commercial Safety'), findsOneWidget);

      final readinessItem = find.text(
        'Main shut-off valve is clearly labeled and unobstructed.',
      );
      await tester.scrollUntilVisible(
        readinessItem,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(readinessItem);
      await tester.pumpAndSettle();
      await tester.tap(readinessItem);
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<CheckboxListTile>(find.byType(CheckboxListTile).first)
            .value,
        isTrue,
      );
    },
  );

  test('Special awareness guides cover children, elderly, and workplaces', () {
    expect(kAudienceSafetyGuides.length, 3);
    final groups = kAudienceSafetyGuides.map((g) => g.group).toSet();
    expect(groups, containsAll(AudienceGroup.values));
    for (final guide in kAudienceSafetyGuides) {
      expect(guide.heroTitle, isNotEmpty);
      expect(guide.goldenRule, isNotEmpty);
      expect(guide.quickSteps, isNotEmpty);
      expect(guide.rules, isNotEmpty);
      expect(guide.readinessItems, isNotEmpty);
    }
  });

  testWidgets(
    'Emergency Guide opens from Safety Center, tracks steps, and shows helplines',
    (tester) async {
      await tester.pumpWidget(
        const GasGuardApp(initialRoute: AppRoutes.safety),
      );

      expect(find.text('Emergency Leak Guide'), findsOneWidget);
      await tester.tap(find.text('Emergency Leak Guide'));
      await tester.pumpAndSettle();

      expect(find.text('Suspected Gas Leak?'), findsOneWidget);
      expect(find.text('0 of 6 done'), findsOneWidget);

      final scrollable = find.byType(Scrollable).first;
      final firstStep = find.text('Extinguish Open Flames');
      await tester.scrollUntilVisible(firstStep, 200, scrollable: scrollable);
      await tester.ensureVisible(firstStep);
      await tester.pumpAndSettle();
      await tester.tap(firstStep);
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('1 of 6 done'),
        -200,
        scrollable: scrollable,
      );
      expect(find.text('1 of 6 done'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Never Do These'),
        300,
        scrollable: scrollable,
      );
      expect(find.text('Never Do These'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Emergency Helplines'),
        300,
        scrollable: scrollable,
      );
      expect(find.text('1906'), findsOneWidget);
      expect(find.text('112'), findsOneWidget);

      await tester.tap(find.byTooltip('Reset checklist'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('0 of 6 done'),
        -300,
        scrollable: scrollable,
      );
      expect(find.text('0 of 6 done'), findsOneWidget);
    },
  );

  testWidgets(
    'Offline handbook opens from Safety Center with bundled essentials',
    (tester) async {
      await tester.pumpWidget(
        const GasGuardApp(initialRoute: AppRoutes.safety),
      );

      final handbookTile = find.text('Offline Safety Handbook');
      expect(handbookTile, findsOneWidget);
      await tester.tap(handbookTile);
      await tester.pumpAndSettle();

      expect(find.text('Available offline'), findsOneWidget);
      expect(
        find.text(
          'This guidance is included in GasGuard. No connection or download is needed.',
        ),
        findsOneWidget,
      );
      expect(
        find.text(
          'If you smell gas, hear hissing, or feel unwell, leave for fresh air '
          'immediately. Do not delay your exit to finish these steps.',
        ),
        findsOneWidget,
      );

      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('Suspected Leak: What to Do'),
        300,
        scrollable: scrollable,
      );
      expect(find.text('Suspected Leak: What to Do'), findsOneWidget);
      for (final step in kEmergencySteps) {
        await tester.scrollUntilVisible(
          find.text(step.title),
          200,
          scrollable: scrollable,
        );
        expect(find.text(step.title), findsOneWidget);
        expect(
          find.text('${step.shortAction}\n${step.detail}'),
          findsOneWidget,
        );
      }

      await tester.scrollUntilVisible(
        find.text('Never Do These'),
        300,
        scrollable: scrollable,
      );
      expect(find.text('Never Do These'), findsOneWidget);
      for (final dont in kEmergencyDonts) {
        await tester.scrollUntilVisible(
          find.text(dont),
          200,
          scrollable: scrollable,
        );
        expect(find.text(dont), findsOneWidget);
      }

      await tester.scrollUntilVisible(
        find.text('Emergency Numbers'),
        300,
        scrollable: scrollable,
      );
      expect(find.text('Emergency Numbers'), findsOneWidget);
      for (final helpline in kEmergencyHelplines) {
        await tester.scrollUntilVisible(
          find.text(helpline.label),
          200,
          scrollable: scrollable,
        );
        expect(find.text(helpline.label), findsOneWidget);
        expect(find.text(helpline.number), findsOneWidget);
        expect(find.text(helpline.note), findsOneWidget);
      }
      await tester.scrollUntilVisible(
        find.text(
          'These numbers are listed for India; confirm emergency contacts for your area.',
        ),
        200,
        scrollable: scrollable,
      );
      expect(
        find.text(
          'These numbers are listed for India; confirm emergency contacts for your area.',
        ),
        findsOneWidget,
      );

      await tester.scrollUntilVisible(
        find.text('Everyday Prevention'),
        300,
        scrollable: scrollable,
      );
      expect(find.text('Everyday Prevention'), findsOneWidget);
      for (final category in PreventionCategory.values) {
        await tester.scrollUntilVisible(
          find.text(category.label),
          200,
          scrollable: scrollable,
        );
        expect(find.text(category.label), findsOneWidget);
        for (final tip in kPreventionTips.where(
          (tip) => tip.category == category,
        )) {
          await tester.scrollUntilVisible(
            find.text(tip.title),
            200,
            scrollable: scrollable,
          );
          expect(find.text(tip.title), findsOneWidget);
          expect(find.text(tip.description), findsOneWidget);
        }
      }

      await tester.scrollUntilVisible(
        find.text('Before Using Gas Again'),
        300,
        scrollable: scrollable,
      );
      expect(find.text('Before Using Gas Again'), findsOneWidget);
      for (final item in kRecoveryChecklist) {
        await tester.scrollUntilVisible(
          find.text(item),
          200,
          scrollable: scrollable,
        );
        expect(find.text(item), findsOneWidget);
      }

      final interactiveGuide = find.text('Open Interactive Emergency Guide');
      await tester.scrollUntilVisible(
        interactiveGuide,
        200,
        scrollable: scrollable,
      );
      await tester.ensureVisible(interactiveGuide);
      await tester.pumpAndSettle();
      await tester.tap(interactiveGuide);
      await tester.pumpAndSettle();
      expect(find.text('Suspected Gas Leak?'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Offline Safety Handbook'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Safety Center'), findsWidgets);
    },
  );

  test('Emergency guide catalog has ordered steps, donts, and helplines', () {
    expect(kEmergencySteps.length, 6);
    for (int i = 0; i < kEmergencySteps.length; i++) {
      expect(kEmergencySteps[i].order, i + 1);
      expect(kEmergencySteps[i].title, isNotEmpty);
      expect(kEmergencySteps[i].detail, isNotEmpty);
    }
    expect(kEmergencyDonts, isNotEmpty);
    expect(kEmergencyHelplines, isNotEmpty);
    expect(kRecoveryChecklist, isNotEmpty);
  });

  testWidgets(
    "Emergency Do's & Don'ts opens from Safety Center and filters rules",
    (tester) async {
      await tester.pumpWidget(
        const GasGuardApp(initialRoute: AppRoutes.safety),
      );

      expect(find.text("Emergency Do's & Don'ts"), findsOneWidget);
      await tester.tap(find.text("Emergency Do's & Don'ts"));
      await tester.pumpAndSettle();

      expect(find.text('Quick Safety Reference'), findsOneWidget);
      expect(find.text('12 rules'), findsOneWidget);

      final dosChip = find.widgetWithText(ChoiceChip, "DO's");
      await tester.ensureVisible(dosChip);
      await tester.pumpAndSettle();
      await tester.tap(dosChip);
      await tester.pumpAndSettle();
      expect(find.text("Critical DO's"), findsOneWidget);
      expect(find.text('6 rules'), findsOneWidget);

      final dontsChip = find.widgetWithText(ChoiceChip, "DON'Ts");
      await tester.ensureVisible(dontsChip);
      await tester.pumpAndSettle();
      await tester.tap(dontsChip);
      await tester.pumpAndSettle();
      expect(find.text("Critical DON'Ts"), findsOneWidget);
      expect(find.text('6 rules'), findsOneWidget);
    },
  );

  test("Emergency Do's & Don'ts catalog is evenly balanced", () {
    expect(kEmergencyGuidelines.length, 12);
    expect(kEmergencyGuidelines.where((e) => e.isDo).length, 6);
    expect(kEmergencyGuidelines.where((e) => !e.isDo).length, 6);
    for (final rule in kEmergencyGuidelines) {
      expect(rule.title, isNotEmpty);
      expect(rule.reason, isNotEmpty);
    }
  });

  testWidgets(
    'Quick Reference opens from Safety Center and shows pocket card facts',
    (tester) async {
      await tester.pumpWidget(
        const GasGuardApp(initialRoute: AppRoutes.safety),
      );

      expect(find.text('Quick Reference Card'), findsOneWidget);
      await tester.tap(find.text('Quick Reference Card'));
      await tester.pumpAndSettle();

      expect(find.text('EMERGENCY POCKET CARD'), findsOneWidget);
      expect(find.text('1906'), findsOneWidget);
      expect(find.text('112'), findsOneWidget);

      final scrollable = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('Flame Color Guide'),
        250,
        scrollable: scrollable,
      );
      expect(find.text('Flame Color Guide'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Key Facts at a Glance'),
        250,
        scrollable: scrollable,
      );
      expect(find.text('Key Facts at a Glance'), findsOneWidget);
    },
  );

  test(
    'Quick reference catalog has complete flame entries and shareable text',
    () {
      expect(kFlameGuide.length, 3);
      expect(kFlameGuide.where((e) => e.isSafe).length, 1);
      expect(kQuickSafetyFacts.length, 4);
      expect(kPocketReferenceText, contains('1906'));
      expect(kPocketReferenceText, contains('SHUT'));
    },
  );

  testWidgets(
    'Emergency Contacts searches, filters, adds, and deletes local contacts',
    (tester) async {
      await tester.pumpWidget(
        const GasGuardApp(initialRoute: AppRoutes.safety),
      );

      expect(find.text('Emergency Contacts'), findsOneWidget);
      await tester.tap(find.text('Emergency Contacts'));
      await tester.pumpAndSettle();

      expect(find.text('Verified Helplines'), findsOneWidget);
      expect(find.text('8 contacts'), findsOneWidget);

      final scrollable = find.byType(Scrollable).first;
      await tester.tap(find.widgetWithText(ChoiceChip, 'Gas Providers'));
      await tester.pumpAndSettle();
      expect(find.text('3 contacts'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Bharatgas (BPCL) SmartLine'),
        200,
        scrollable: scrollable,
      );
      expect(find.text('Bharatgas (BPCL) SmartLine'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.widgetWithText(ChoiceChip, 'All'),
        -200,
        scrollable: scrollable,
      );
      await tester.tap(find.widgetWithText(ChoiceChip, 'All'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Add local contact'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Contact Name'),
        'City PNG Helpline',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Phone Number'),
        '1800-111-222',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();

      expect(find.text('9 contacts'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('City PNG Helpline'),
        200,
        scrollable: scrollable,
      );
      expect(find.text('City PNG Helpline'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.byType(TextField),
        -200,
        scrollable: scrollable,
      );
      await tester.enterText(find.byType(TextField), 'City PNG');
      await tester.pumpAndSettle();
      expect(find.text('1 contact'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.byTooltip('Delete contact'),
        200,
        scrollable: scrollable,
      );
      await tester.tap(find.byTooltip('Delete contact'));
      await tester.pumpAndSettle();
      expect(find.text('No Matching Contacts'), findsOneWidget);
    },
  );

  test(
    'Verified emergency contacts catalog contains services and gas providers',
    () {
      expect(kVerifiedEmergencyContacts.length, 8);
      expect(
        kVerifiedEmergencyContacts
            .where((c) => c.category == ContactCategory.emergencyService)
            .length,
        5,
      );
      expect(
        kVerifiedEmergencyContacts
            .where((c) => c.category == ContactCategory.gasProvider)
            .length,
        3,
      );
      expect(kVerifiedEmergencyContacts.every((c) => c.isVerified), isTrue);
      expect(kVerifiedEmergencyContacts.first.matchesQuery('1906'), isTrue);
    },
  );

  testWidgets(
    'Accessibility Mode shows oversized steps and switches to emergency numbers',
    (tester) async {
      await tester.pumpWidget(
        const GasGuardApp(initialRoute: AppRoutes.safety),
      );

      expect(find.text('Accessibility Mode'), findsOneWidget);
      await tester.tap(find.text('Accessibility Mode'));
      await tester.pumpAndSettle();

      expect(find.text('SIMPLE EMERGENCY MODE'), findsOneWidget);
      expect(find.text('1. TURN OFF GAS'), findsOneWidget);
      expect(find.text('2. OPEN WINDOWS'), findsOneWidget);

      await tester.tap(find.text('CALL HELP'));
      await tester.pumpAndSettle();

      expect(find.text('1906'), findsOneWidget);
      expect(find.text('112'), findsOneWidget);

      await tester.tap(find.text('EXIT'));
      await tester.pumpAndSettle();
      expect(find.text('SIMPLE EMERGENCY MODE'), findsNothing);
    },
  );

  testWidgets(
    'Household Safety Checklist checks items, filters rooms, adds custom item, and saves audit',
    (tester) async {
      await tester.pumpWidget(
        const GasGuardApp(initialRoute: AppRoutes.safety),
      );

      expect(find.text('Household Safety Checklist'), findsOneWidget);
      await tester.tap(find.text('Household Safety Checklist'));
      await tester.pumpAndSettle();

      expect(find.text('Household Safety Audit'), findsOneWidget);
      expect(find.text('0 of 12 checked'), findsOneWidget);

      final scrollable = find.byType(Scrollable).first;
      final firstItem = find.text('All burners show a steady blue flame');
      await tester.scrollUntilVisible(firstItem, 200, scrollable: scrollable);
      await tester.ensureVisible(firstItem);
      await tester.pumpAndSettle();
      await tester.tap(firstItem);
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('1 of 12 checked'),
        -200,
        scrollable: scrollable,
      );
      expect(find.text('1 of 12 checked'), findsOneWidget);

      final kitchenChip = find.widgetWithText(ChoiceChip, 'Kitchen');
      await tester.ensureVisible(kitchenChip);
      await tester.pumpAndSettle();
      await tester.tap(kitchenChip);
      await tester.pumpAndSettle();
      expect(find.text('3 items'), findsOneWidget);

      await tester.tap(find.byTooltip('Add checklist item'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Check Item'),
        'Check gas detector battery',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Add'));
      await tester.pumpAndSettle();
      expect(find.text('4 items'), findsOneWidget);

      final saveAudit = find.widgetWithText(
        FilledButton,
        'Save Audit Progress (8%)',
      );
      await tester.scrollUntilVisible(saveAudit, 250, scrollable: scrollable);
      await tester.ensureVisible(saveAudit);
      await tester.pumpAndSettle();
      await tester.tap(saveAudit);
      await tester.pumpAndSettle();
      expect(find.text('Household safety audit saved.'), findsOneWidget);

      await tester.tap(find.byTooltip('Reset checklist'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('0 of 13 checked'),
        -300,
        scrollable: scrollable,
      );
      expect(find.text('0 of 13 checked'), findsOneWidget);
    },
  );

  test('Household safety checklist covers all four rooms evenly', () {
    expect(kDefaultHouseholdChecklist.length, 12);
    for (final room in ChecklistRoom.values) {
      expect(
        kDefaultHouseholdChecklist.where((item) => item.room == room).length,
        3,
      );
    }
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

  test('Gas safety quizzes catalog has valid questions and options', () {
    expect(kGasSafetyQuizzes.length, 4);
    for (final quiz in kGasSafetyQuizzes) {
      expect(quiz.title, isNotEmpty);
      expect(quiz.questions.length, 5);
      for (final question in quiz.questions) {
        expect(question.question, isNotEmpty);
        expect(question.options.length, 4);
        expect(
          question.correctIndex,
          inInclusiveRange(0, question.options.length - 1),
        );
        expect(question.explanation, isNotEmpty);
      }
    }
  });

  testWidgets('Gas safety quiz filters, scores answers, and completes', (
    tester,
  ) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Quiz'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Gas Safety Quizzes'), findsOneWidget);
    expect(find.text('0 of 4 completed'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Emergency'));
    await tester.pumpAndSettle();
    expect(find.text('1 quiz'), findsOneWidget);

    await tester.tap(find.text('Emergency Leak Response'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 5'), findsOneWidget);
    await tester.tap(
      find.text('Flipping electric light switches or using the exhaust fan'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);

    final emergencyQuiz = kGasSafetyQuizzes.firstWhere(
      (q) => q.id == 'quiz-emergency-response',
    );
    final scrollable = find.byType(Scrollable).first;
    for (int i = 1; i < emergencyQuiz.questions.length; i++) {
      final nextButton = find.widgetWithText(FilledButton, 'Next Question');
      await tester.scrollUntilVisible(nextButton, 200, scrollable: scrollable);
      await tester.tap(nextButton);
      await tester.pumpAndSettle();

      final question = emergencyQuiz.questions[i];
      await tester.tap(find.text(question.options[question.correctIndex]));
      await tester.pumpAndSettle();
    }

    final seeResults = find.widgetWithText(FilledButton, 'See Results');
    await tester.scrollUntilVisible(seeResults, 200, scrollable: scrollable);
    await tester.tap(seeResults);
    await tester.pumpAndSettle();

    expect(find.text('Quiz Results'), findsOneWidget);
    expect(find.text('You scored 5 out of 5 (100%)'), findsOneWidget);
    expect(find.text('Answer Review & Explanations'), findsOneWidget);
    expect(
      find.textContaining(
        emergencyQuiz.questions.first.options[emergencyQuiz.questions.first.correctIndex],
      ),
      findsOneWidget,
    );
    expect(find.text(emergencyQuiz.questions.first.explanation), findsOneWidget);
  });

  test('Knowledge challenge calculates points, ranks, and badges', () {
    expect(calculateQuizPoints(score: 0, total: 5), 0);
    expect(calculateQuizPoints(score: 3, total: 5), 55);
    expect(calculateQuizPoints(score: 5, total: 5), 100);

    expect(safetyRankForPoints(0), 'Safety Novice');
    expect(safetyRankForPoints(100), 'Safety Aware');
    expect(safetyRankForPoints(200), 'Safety Pro');
    expect(safetyRankForPoints(400), 'GasGuard Champion');

    expect(kKnowledgeBadges.length, 4);
    expect(
      kKnowledgeBadges
          .where(
            (b) => b.isUnlocked(
              totalPoints: 100,
              completedQuizzes: 1,
              hasPerfectScore: true,
            ),
          )
          .length,
      3,
    );
  });

  test('Emergency scenarios catalog has valid choices and explanations', () {
    expect(kEmergencyScenarios.length, 4);
    for (final scenario in kEmergencyScenarios) {
      expect(scenario.title, isNotEmpty);
      expect(scenario.situation, isNotEmpty);
      expect(scenario.choices.length, 3);
      expect(
        scenario.choices.where((c) => c.isRecommended).length,
        1,
      );
      for (final choice in scenario.choices) {
        expect(choice.label, isNotEmpty);
        expect(choice.outcome, isNotEmpty);
        expect(choice.explanation, isNotEmpty);
      }
    }
  });

  testWidgets('Safety Search filters topics, gas info, and shows empty state', (
    tester,
  ) async {
    await tester.pumpWidget(
      const GasGuardApp(initialRoute: AppRoutes.safetySearch),
    );

    expect(find.text('Search Safety'), findsOneWidget);
    expect(find.text('All Safety Information'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzznomatch');
    await tester.pumpAndSettle();
    expect(find.text('No Matching Safety Info'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();
    expect(find.text('All Safety Information'), findsOneWidget);
  });

  testWidgets('Bookmarks screen saves and removes favorite safety topics', (
    tester,
  ) async {
    await tester.pumpWidget(
      const GasGuardApp(initialRoute: AppRoutes.bookmarks),
    );

    expect(find.text('No Bookmarks Yet'), findsOneWidget);
    expect(find.text('0 saved'), findsOneWidget);

    final saveButton = find.byTooltip('Save bookmark').first;
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('1 saved'), findsOneWidget);
    expect(find.text('No Bookmarks Yet'), findsNothing);

    await tester.tap(find.byTooltip('Remove bookmark').first);
    await tester.pumpAndSettle();

    expect(find.text('0 saved'), findsOneWidget);
    expect(find.text('No Bookmarks Yet'), findsOneWidget);
  });

  test('Supported languages are sorted alphabetically and localize strings', () {
    final names = kSupportedLanguages.map((lang) => lang.name).toList();
    final sorted = [...names]..sort();
    expect(names, sorted);
    expect(names, containsAll(['English', 'Tamil', 'Hindi', 'Malayalam', 'Kannada']));

    expect(const AppStrings('en').home, 'Home');
    expect(const AppStrings('ta').home, 'முகப்பு');
    expect(const AppStrings('hi').home, 'होम');
    expect(const AppStrings('ml').home, 'ഹോം');
    expect(const AppStrings('kn').home, 'ಹೋಮ್');
  });

  testWidgets('Settings opens Language Settings and updates app language', (
    tester,
  ) async {
    await tester.pumpWidget(const GasGuardApp(initialRoute: AppRoutes.home));

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Language'), findsOneWidget);

    await tester.tap(find.text('Language'));
    await tester.pumpAndSettle();
    expect(find.text('Supported Languages (A–Z)'), findsOneWidget);

    final tamilTile = find.text('Tamil');
    await tester.scrollUntilVisible(
      tamilTile,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(tamilTile);
    await tester.pumpAndSettle();
    expect(find.text('மொழி'), findsOneWidget);
  });
}
