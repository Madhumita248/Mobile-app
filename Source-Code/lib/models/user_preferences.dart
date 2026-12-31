/// User profile category determining typical gas demand and safety guidance.
enum UserCategory {
  household('Household', 'Home kitchens & families'),
  commercial('Commercial', 'Restaurants, cafes & bakeries'),
  hostel('Hostel / Shared', 'Dormitories & shared kitchens'),
  industrial('Industrial', 'Workshops & light manufacturing'),
  rural('Rural / Farm', 'Agricultural & rural homes');

  const UserCategory(this.label, this.description);

  final String label;
  final String description;
}

/// Primary gas supply source used by the customer.
enum GasType {
  lpg('LPG', 'Bottled cylinder supply'),
  png('PNG', 'Piped natural gas'),
  cng('CNG', 'Compressed natural gas'),
  mixed('Mixed', 'Multiple gas sources');

  const GasType(this.label, this.description);

  final String label;
  final String description;
}

/// Typical daily gas consumption tier.
enum UsageFrequency {
  light('Light', 'Occasional cooking or heating', 0.25),
  moderate('Moderate', 'Regular daily home cooking', 0.45),
  heavy('Heavy', 'Large-batch or frequent cooking', 0.85),
  continuous('Continuous', 'All-day commercial or workshop use', 2.0);

  const UsageFrequency(this.label, this.description, this.estimatedKgPerDay);

  final String label;
  final String description;
  final double estimatedKgPerDay;
}

/// Available standard cylinder weights in kilograms.
const List<double> kStandardCylinderSizesKg = [5.0, 14.2, 19.0, 35.0, 47.5];

/// Available primary gas usage purpose tags.
const List<String> kGasUsagePurposes = [
  'Daily Cooking',
  'Water Heating',
  'Space Heating',
  'Baking / Catering',
  'Backup Supply',
  'Industrial Process',
];

/// Immutable model storing a user's category and gas usage preferences.
class UserPreferences {
  const UserPreferences({
    this.category = UserCategory.household,
    this.gasType = GasType.lpg,
    this.usageFrequency = UsageFrequency.moderate,
    this.cylinderSizeKg = 14.2,
    this.lowGasThresholdPercent = 20,
    this.usagePurposes = const {'Daily Cooking'},
    this.autoRefillReminder = true,
    this.safetyCheckReminder = true,
  });

  final UserCategory category;
  final GasType gasType;
  final UsageFrequency usageFrequency;
  final double cylinderSizeKg;
  final int lowGasThresholdPercent;
  final Set<String> usagePurposes;
  final bool autoRefillReminder;
  final bool safetyCheckReminder;

  /// Whether cylinder weight selection applies to the chosen gas type.
  bool get usesCylinders => gasType == GasType.lpg || gasType == GasType.mixed;

  /// Estimated daily gas consumption in kg/day.
  double get estimatedDailyUsageKg => usageFrequency.estimatedKgPerDay;

  /// Estimated days a full cylinder lasts at the selected usage intensity.
  int get estimatedDaysPerCylinder {
    if (estimatedDailyUsageKg <= 0) return 0;
    return (cylinderSizeKg / estimatedDailyUsageKg).round();
  }

  /// Formatted cylinder weight label without trailing `.0`.
  String get formattedCylinderSize {
    final isWhole = cylinderSizeKg == cylinderSizeKg.roundToDouble();
    final value = isWhole
        ? cylinderSizeKg.toInt().toString()
        : cylinderSizeKg.toStringAsFixed(1);
    return '$value kg';
  }

  /// Short single-line summary used in account and settings previews.
  String get summary =>
      '${category.label} • ${gasType.label} • ${usageFrequency.label}';

  UserPreferences copyWith({
    UserCategory? category,
    GasType? gasType,
    UsageFrequency? usageFrequency,
    double? cylinderSizeKg,
    int? lowGasThresholdPercent,
    Set<String>? usagePurposes,
    bool? autoRefillReminder,
    bool? safetyCheckReminder,
  }) {
    return UserPreferences(
      category: category ?? this.category,
      gasType: gasType ?? this.gasType,
      usageFrequency: usageFrequency ?? this.usageFrequency,
      cylinderSizeKg: cylinderSizeKg ?? this.cylinderSizeKg,
      lowGasThresholdPercent:
          lowGasThresholdPercent ?? this.lowGasThresholdPercent,
      usagePurposes: usagePurposes ?? this.usagePurposes,
      autoRefillReminder: autoRefillReminder ?? this.autoRefillReminder,
      safetyCheckReminder: safetyCheckReminder ?? this.safetyCheckReminder,
    );
  }
}
