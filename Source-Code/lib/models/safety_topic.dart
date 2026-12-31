/// Priority badge shown on gas safety topic cards.
enum SafetyTopicPriority {
  essential('Essential'),
  recommended('Recommended'),
  tip('Tip');

  const SafetyTopicPriority(this.label);

  final String label;
}

/// Functional category used to select icons and colors for safety topics.
enum SafetyTopicCategory {
  leakDetection,
  ventilation,
  cylinderCare,
  emergency,
  appliances,
  inspection,
}

/// Immutable educational gas safety topic displayed on the dashboard.
class SafetyTopic {
  const SafetyTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.priority,
    required this.readTimeMinutes,
    required this.steps,
  });

  final String id;
  final String title;
  final String subtitle;
  final SafetyTopicCategory category;
  final SafetyTopicPriority priority;
  final int readTimeMinutes;
  final List<String> steps;
}

/// Curated gas safety topics shown on the GasGuard home dashboard.
const List<SafetyTopic> kSafetyTopics = [
  SafetyTopic(
    id: 'leak-detection',
    title: 'Detecting Gas Leaks',
    subtitle: 'Spot odor, hissing sounds, and soapy-water bubble checks.',
    category: SafetyTopicCategory.leakDetection,
    priority: SafetyTopicPriority.essential,
    readTimeMinutes: 2,
    steps: [
      'Notice any strong sulfur or rotten-egg smell near stoves or cylinders.',
      'Listen closely for a faint hissing sound around the valve or hose.',
      'Apply soapy water along the regulator and hose joint — bubbles indicate a leak.',
      'Never use a match, lighter, or electric switch to test for a leak.',
    ],
  ),
  SafetyTopic(
    id: 'emergency-shutoff',
    title: 'Emergency Shut-Off',
    subtitle: 'First 60 seconds action steps if you suspect a leak.',
    category: SafetyTopicCategory.emergency,
    priority: SafetyTopicPriority.essential,
    readTimeMinutes: 2,
    steps: [
      'Turn off the cylinder regulator knob and all burner controls immediately.',
      'Open doors and windows wide to ventilate gas outdoors.',
      'Avoid flipping electrical switches, fans, or ringing doorbells.',
      'Move everyone outside and call your emergency gas helpline from a safe distance.',
    ],
  ),
  SafetyTopic(
    id: 'cylinder-storage',
    title: 'Safe Cylinder Storage',
    subtitle: 'Upright placement, heat clearance, and airflow rules.',
    category: SafetyTopicCategory.cylinderCare,
    priority: SafetyTopicPriority.recommended,
    readTimeMinutes: 3,
    steps: [
      'Always keep cylinders upright on a flat, well-ventilated floor.',
      'Store away from direct sunlight, stoves, and electrical outlets.',
      'Keep the safety cap fitted on spare cylinders when not in use.',
      'Check the expiry/retest date stamped on the cylinder collar.',
    ],
  ),
  SafetyTopic(
    id: 'proper-ventilation',
    title: 'Kitchen Ventilation',
    subtitle: 'Maintain steady fresh airflow during and after cooking.',
    category: SafetyTopicCategory.ventilation,
    priority: SafetyTopicPriority.recommended,
    readTimeMinutes: 2,
    steps: [
      'Keep at least one window or vent slightly open while cooking.',
      'Remember LPG is heavier than air and settles near floor level.',
      'Clean exhaust fan grilles regularly so airflow stays unobstructed.',
      'Never block lower wall vents near cylinder cabinets.',
    ],
  ),
  SafetyTopic(
    id: 'hose-regulator-care',
    title: 'Hose & Regulator Care',
    subtitle: 'Replace worn rubber tubes and check tight fittings.',
    category: SafetyTopicCategory.appliances,
    priority: SafetyTopicPriority.tip,
    readTimeMinutes: 2,
    steps: [
      'Use only certified reinforced gas tubing within its validity period.',
      'Inspect the hose monthly for cracks, stiffness, or burn marks.',
      'Ensure clamps are firmly tightened on both regulator and stove ends.',
      'Keep the hose routed away from sharp edges and hot surfaces.',
    ],
  ),
  SafetyTopic(
    id: 'monthly-inspection',
    title: 'Monthly Safety Check',
    subtitle: 'A quick 5-point inspection checklist for peace of mind.',
    category: SafetyTopicCategory.inspection,
    priority: SafetyTopicPriority.tip,
    readTimeMinutes: 3,
    steps: [
      'Verify burners light cleanly with a steady blue flame.',
      'Check that the regulator snaps firmly onto the cylinder valve.',
      'Confirm emergency helpline numbers are easy for everyone to find.',
      'Log your cylinder weight or reading inside GasGuard for trend tracking.',
    ],
  ),
];
