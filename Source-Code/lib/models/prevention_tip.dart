/// Category organizing practical gas leak prevention habits.
enum PreventionCategory {
  dailyHabits('Daily Habits'),
  equipment('Equipment Care'),
  storage('Storage & Airflow'),
  delivery('Cylinder Swap');

  const PreventionCategory(this.label);

  final String label;
}

/// Immutable practical gas leak prevention tip that users can check off.
class PreventionTip {
  const PreventionTip({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
  });

  final String id;
  final String title;
  final String description;
  final PreventionCategory category;
}

/// Curated catalog of 12 practical gas leak prevention tips.
const List<PreventionTip> kPreventionTips = [
  PreventionTip(
    id: 'daily-regulator-off',
    title: 'Turn off the regulator at night',
    description:
        'Close the cylinder regulator knob after the final meal and whenever leaving home.',
    category: PreventionCategory.dailyHabits,
  ),
  PreventionTip(
    id: 'daily-stay-nearby',
    title: 'Never leave active burners unattended',
    description:
        'Watch boiling liquids closely so sudden boil-overs or gusts do not put out the flame.',
    category: PreventionCategory.dailyHabits,
  ),
  PreventionTip(
    id: 'daily-clear-range',
    title: 'Keep flammables away from stoves',
    description:
        'Move dish towels, aerosol cans, plastics, and curtains well away from open burners.',
    category: PreventionCategory.dailyHabits,
  ),
  PreventionTip(
    id: 'equip-hose-expiry',
    title: 'Check gas hose validity & condition',
    description:
        'Look for cracks, stiffness, or pest damage monthly and replace certified tubing on schedule.',
    category: PreventionCategory.equipment,
  ),
  PreventionTip(
    id: 'equip-blue-flame',
    title: 'Verify a steady blue flame',
    description:
        'Clean clogged burner ports if flames turn yellow or orange or leave soot on cookware.',
    category: PreventionCategory.equipment,
  ),
  PreventionTip(
    id: 'equip-clamps',
    title: 'Inspect clamps and regulator fit',
    description:
        'Confirm metal hose clamps stay snug at both ends and the regulator locks without wobbling.',
    category: PreventionCategory.equipment,
  ),
  PreventionTip(
    id: 'storage-upright',
    title: 'Keep cylinders upright & secure',
    description:
        'Place active and spare cylinders vertically on a flat, dry floor where they cannot tip.',
    category: PreventionCategory.storage,
  ),
  PreventionTip(
    id: 'storage-ventilation',
    title: 'Maintain cross-ventilation',
    description:
        'Keep kitchen windows slightly open while cooking and never block lower floor air vents.',
    category: PreventionCategory.storage,
  ),
  PreventionTip(
    id: 'storage-cap',
    title: 'Cap spare cylinders tightly',
    description:
        'Keep the safety cap on disconnected cylinders and store them away from direct sunlight.',
    category: PreventionCategory.storage,
  ),
  PreventionTip(
    id: 'delivery-seal',
    title: 'Check the tamper-evident seal',
    description:
        'Accept only cylinders with an intact delivery seal, no heavy rust, and a valid retest date.',
    category: PreventionCategory.delivery,
  ),
  PreventionTip(
    id: 'delivery-washer',
    title: 'Inspect the valve rubber washer',
    description:
        'Before connecting a refill, verify the O-ring inside the valve is intact and clean.',
    category: PreventionCategory.delivery,
  ),
  PreventionTip(
    id: 'delivery-soap-test',
    title: 'Perform a soapy-water check',
    description:
        'Brush soapy water around the newly fitted regulator joint — rising bubbles mean reject the cylinder.',
    category: PreventionCategory.delivery,
  ),
];
