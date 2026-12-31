/// Compact entry explaining burner flame colors at a glance.
class FlameGuideEntry {
  const FlameGuideEntry({
    required this.name,
    required this.status,
    required this.action,
    required this.isSafe,
  });

  final String name;
  final String status;
  final String action;
  final bool isSafe;
}

/// Concise key-value safety reminder for the one-page pocket reference.
class QuickRefFact {
  const QuickRefFact({
    required this.label,
    required this.value,
    required this.detail,
  });

  final String label;
  final String value;
  final String detail;
}

/// Short scannable flame color reference.
const List<FlameGuideEntry> kFlameGuide = [
  FlameGuideEntry(
    name: 'Steady Blue',
    status: 'Safe & clean combustion',
    action: 'Normal operation — keep kitchen ventilated.',
    isSafe: true,
  ),
  FlameGuideEntry(
    name: 'Yellow / Orange',
    status: 'Incomplete combustion (CO risk)',
    action: 'Open windows, clean burner ports, or schedule service.',
    isSafe: false,
  ),
  FlameGuideEntry(
    name: 'Sputtering / Lifting',
    status: 'Air/pressure imbalance',
    action: 'Turn burner off and have regulator/line checked.',
    isSafe: false,
  ),
];

/// Ultra-concise gas safety facts for quick recall.
const List<QuickRefFact> kQuickSafetyFacts = [
  QuickRefFact(
    label: 'LPG (Cylinders)',
    value: 'Heavier than air — sinks',
    detail: 'Keep lower floor vents clear and cylinders upright.',
  ),
  QuickRefFact(
    label: 'PNG / CNG',
    value: 'Lighter than air — rises',
    detail: 'Open upper windows and know your meter valve.',
  ),
  QuickRefFact(
    label: 'Safe Leak Test',
    value: 'Soapy water only',
    detail: 'Repeating bubbles = leak. Never use flames.',
  ),
  QuickRefFact(
    label: 'Electrical Rule',
    value: 'Zero switches',
    detail: 'Do not turn lights, fans, or phones ON/OFF indoors.',
  ),
];

/// Plain-text shareable summary copied by the Quick Reference screen.
const String kPocketReferenceText = '''
GasGuard Emergency Quick Reference
1. SHUT off stove knobs & regulator/main valve
2. OPEN doors & windows for natural airflow
3. NO sparks, switches, fans, or matches
4. EXIT everyone calmly to fresh air
5. CALL from outside: LPG 1906 | Emergency 112 | Fire 101 | Ambulance 108

Flame Guide: Blue = Safe | Yellow/Orange = CO risk (service) | Sputtering = Turn off
Leak Test: Soapy water only — bubbles mean shut off & call a technician.
''';
