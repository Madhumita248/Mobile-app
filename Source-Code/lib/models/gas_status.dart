/// Overall gas safety state used across GasGuard views and alerts.
enum GasSafetyLevel {
  safe('Safe', 'All monitored levels are within normal range.'),
  warning('Warning', 'Elevated reading or low cylinder level detected.'),
  critical('Critical', 'Immediate attention and ventilation recommended.');

  const GasSafetyLevel(this.label, this.summary);

  final String label;
  final String summary;
}
