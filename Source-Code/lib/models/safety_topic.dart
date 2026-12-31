/// Priority badge shown on gas safety topic cards.
enum SafetyTopicPriority {
  essential('Essential'),
  recommended('Recommended'),
  tip('Tip');

  const SafetyTopicPriority(this.label);

  final String label;
}

/// Functional category used to filter, group, and style safety topics.
enum SafetyTopicCategory {
  leakDetection('Leak Detection'),
  ventilation('Ventilation'),
  cylinderCare('Cylinder Care'),
  emergency('Emergency'),
  appliances('Appliances'),
  inspection('Inspection');

  const SafetyTopicCategory(this.label);

  final String label;
}

/// Immutable educational gas safety topic displayed in the dashboard and library.
class SafetyTopic {
  const SafetyTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.priority,
    required this.readTimeMinutes,
    required this.steps,
    this.keyTakeaway = '',
    this.dos = const [],
    this.donts = const [],
  });

  final String id;
  final String title;
  final String subtitle;
  final SafetyTopicCategory category;
  final SafetyTopicPriority priority;
  final int readTimeMinutes;
  final List<String> steps;
  final String keyTakeaway;
  final List<String> dos;
  final List<String> donts;

  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    return title.toLowerCase().contains(normalized) ||
        subtitle.toLowerCase().contains(normalized) ||
        category.label.toLowerCase().contains(normalized) ||
        priority.label.toLowerCase().contains(normalized);
  }
}

/// Curated gas safety awareness library for GasGuard.
const List<SafetyTopic> kSafetyTopics = [
  SafetyTopic(
    id: 'leak-detection',
    title: 'Detecting Gas Leaks',
    subtitle: 'Spot odor, hissing sounds, and soapy-water bubble checks.',
    category: SafetyTopicCategory.leakDetection,
    priority: SafetyTopicPriority.essential,
    readTimeMinutes: 2,
    keyTakeaway:
        'Always trust your senses and soapy-water tests — never check for a gas leak with a flame.',
    steps: [
      'Notice any strong sulfur or rotten-egg smell near stoves or cylinders.',
      'Listen closely for a faint hissing sound around the valve or hose.',
      'Apply soapy water along the regulator and hose joint — bubbles indicate a leak.',
      'Never use a match, lighter, or electric switch to test for a leak.',
    ],
    dos: [
      'Use soapy water to inspect suspicious joints safely.',
      'Turn off the regulator immediately if odor persists.',
      'Check the valve seal after every new cylinder delivery.',
    ],
    donts: [
      'Never light matches or lighters near a suspected leak.',
      'Do not ignore a faint gas smell even if it seems temporary.',
      'Avoid turning on exhaust fans or lights during a leak.',
    ],
  ),
  SafetyTopic(
    id: 'emergency-shutoff',
    title: 'Emergency Shut-Off',
    subtitle: 'First 60 seconds action steps if you suspect a leak.',
    category: SafetyTopicCategory.emergency,
    priority: SafetyTopicPriority.essential,
    readTimeMinutes: 2,
    keyTakeaway:
        'Shut off the supply, ventilate naturally, avoid sparks, and step outside before calling for help.',
    steps: [
      'Turn off the cylinder regulator knob and all burner controls immediately.',
      'Open doors and windows wide to ventilate gas outdoors.',
      'Avoid flipping electrical switches, fans, or ringing doorbells.',
      'Move everyone outside and call your emergency gas helpline from a safe distance.',
    ],
    dos: [
      'Keep exits clear and alert everyone in the home calmly.',
      'Place phones outside before dialing emergency services.',
      'Wait for a qualified technician before restarting appliances.',
    ],
    donts: [
      'Never unplug appliances or switch circuit breakers inside a gas-filled room.',
      'Do not re-enter the area until the odor has completely cleared.',
      'Do not attempt DIY repairs on damaged valves or regulators.',
    ],
  ),
  SafetyTopic(
    id: 'cylinder-storage',
    title: 'Safe Cylinder Storage',
    subtitle: 'Upright placement, heat clearance, and airflow rules.',
    category: SafetyTopicCategory.cylinderCare,
    priority: SafetyTopicPriority.recommended,
    readTimeMinutes: 3,
    keyTakeaway:
        'Store cylinders upright, away from heat and enclosed spaces, with the safety cap secured.',
    steps: [
      'Always keep cylinders upright on a flat, well-ventilated floor.',
      'Store away from direct sunlight, stoves, and electrical outlets.',
      'Keep the safety cap fitted on spare cylinders when not in use.',
      'Check the expiry/retest date stamped on the cylinder collar.',
    ],
    dos: [
      'Keep at least 1 meter clearance from open flames and hot appliances.',
      'Keep spare cylinders capped and shielded from moisture.',
      'Confirm the stove sits slightly above cylinder valve height.',
    ],
    donts: [
      'Never lay a gas cylinder on its side or upside down.',
      'Avoid storing cylinders in basements or unventilated cupboards.',
      'Do not stack heavy objects or cloth covers over cylinder valves.',
    ],
  ),
  SafetyTopic(
    id: 'proper-ventilation',
    title: 'Kitchen Ventilation',
    subtitle: 'Maintain steady fresh airflow during and after cooking.',
    category: SafetyTopicCategory.ventilation,
    priority: SafetyTopicPriority.recommended,
    readTimeMinutes: 2,
    keyTakeaway:
        'Cross-ventilation prevents trapped fumes and disperses heavier-than-air LPG safely.',
    steps: [
      'Keep at least one window or vent slightly open while cooking.',
      'Remember LPG is heavier than air and settles near floor level.',
      'Clean exhaust fan grilles regularly so airflow stays unobstructed.',
      'Never block lower wall vents near cylinder cabinets.',
    ],
    dos: [
      'Open windows early before igniting burners.',
      'Keep floor-level air vents free from boxes or curtains.',
      'Run clean ventilation hoods during long simmering sessions.',
    ],
    donts: [
      'Never seal a kitchen completely airtight while burning gas.',
      'Do not let grease buildup clog chimneys or exhaust grilles.',
      'Avoid using outdoor gas stoves inside closed rooms.',
    ],
  ),
  SafetyTopic(
    id: 'carbon-monoxide',
    title: 'Carbon Monoxide Risks',
    subtitle: 'Recognize yellow flames, soot buildup, and warning symptoms.',
    category: SafetyTopicCategory.ventilation,
    priority: SafetyTopicPriority.essential,
    readTimeMinutes: 3,
    keyTakeaway:
        'A clean blue flame signals safe combustion — persistent yellow or orange flames need servicing.',
    steps: [
      'Watch burner flame color: steady blue indicates complete combustion.',
      'Note black soot on cookware bottoms or yellow, flickering flames.',
      'Learn symptoms: sudden headache, dizziness, nausea, or drowsiness.',
      'Install a carbon monoxide detector near sleeping and kitchen zones if using indoor heaters.',
    ],
    dos: [
      'Service burners promptly if flames turn persistently yellow.',
      'Step into fresh air immediately if multiple people feel dizzy.',
      'Keep flues and chimney ducts inspected annually.',
    ],
    donts: [
      'Never use a kitchen stove or oven to heat a room.',
      'Do not ignore soot marks forming around appliance vents.',
      'Never run unvented heaters while sleeping.',
    ],
  ),
  SafetyTopic(
    id: 'cylinder-swap',
    title: 'Safe Cylinder Swap',
    subtitle: 'Checklist for safely disconnecting and fitting a refill.',
    category: SafetyTopicCategory.cylinderCare,
    priority: SafetyTopicPriority.recommended,
    readTimeMinutes: 2,
    keyTakeaway:
        'Extinguish every nearby flame and verify the rubber washer before locking the regulator.',
    steps: [
      'Turn off all stove knobs and confirm no open flames are nearby.',
      'Switch the regulator knob off and lift the release collar to detach.',
      'Inspect the new cylinder collar date, seal integrity, and rubber washer.',
      'Press the regulator firmly until it clicks, then switch on and listen for leaks.',
    ],
    dos: [
      'Check that the tamper-evident delivery seal is intact.',
      'Keep the empty cylinder capped after swapping.',
      'Verify the burner lights cleanly after reconnecting.',
    ],
    donts: [
      'Never force a jammed regulator onto a valve.',
      'Do not accept dented, rusted, or leaking delivery cylinders.',
      'Avoid changing cylinders while smoking or using nearby incense.',
    ],
  ),
  SafetyTopic(
    id: 'hose-regulator-care',
    title: 'Hose & Regulator Care',
    subtitle: 'Replace worn rubber tubes and check tight fittings.',
    category: SafetyTopicCategory.appliances,
    priority: SafetyTopicPriority.tip,
    readTimeMinutes: 2,
    keyTakeaway:
        'Replace certified gas hoses on schedule and never tape over cracked rubber tubing.',
    steps: [
      'Use only certified reinforced gas tubing within its validity period.',
      'Inspect the hose monthly for cracks, stiffness, or burn marks.',
      'Ensure clamps are firmly tightened on both regulator and stove ends.',
      'Keep the hose routed away from sharp edges and hot surfaces.',
    ],
    dos: [
      'Record your hose installation date so replacements stay timely.',
      'Keep the hose slightly slack rather than tightly stretched.',
      'Use proper metal hose clamps at both ends.',
    ],
    donts: [
      'Never repair a leaking hose with electrical or duct tape.',
      'Do not paint over or bend gas tubing sharply.',
      'Avoid exceeding the recommended hose length.',
    ],
  ),
  SafetyTopic(
    id: 'monthly-inspection',
    title: 'Monthly Safety Check',
    subtitle: 'A quick 5-point inspection checklist for peace of mind.',
    category: SafetyTopicCategory.inspection,
    priority: SafetyTopicPriority.tip,
    readTimeMinutes: 3,
    keyTakeaway:
        'Five minutes once a month catches wear and loose fittings long before they become hazards.',
    steps: [
      'Verify burners light cleanly with a steady blue flame.',
      'Check that the regulator snaps firmly onto the cylinder valve.',
      'Confirm emergency helpline numbers are easy for everyone to find.',
      'Log your cylinder weight or reading inside GasGuard for trend tracking.',
    ],
    dos: [
      'Set a recurring monthly reminder inside GasGuard.',
      'Wipe burner ports dry so food residue does not block gas flow.',
      'Review emergency shut-off steps with everyone in the household.',
    ],
    donts: [
      'Do not postpone replacing cracked knobs or loose valves.',
      'Avoid letting children play near stove controls or cylinders.',
      'Do not keep flammable sprays next to the cooking range.',
    ],
  ),
];
