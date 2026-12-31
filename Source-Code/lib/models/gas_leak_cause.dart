/// Risk severity associated with a common cause of gas leakage.
enum LeakRiskLevel {
  high('High Risk'),
  medium('Medium Risk'),
  low('Low Risk');

  const LeakRiskLevel(this.label);

  final String label;
}

/// Source group classifying why a gas leak occurs.
enum LeakCauseCategory {
  equipment('Equipment'),
  behavior('Usage Habit'),
  environment('Storage & Environment');

  const LeakCauseCategory(this.label);

  final String label;
}

/// Immutable educational entry describing a common cause of gas leaks.
class GasLeakCause {
  const GasLeakCause({
    required this.id,
    required this.title,
    required this.summary,
    required this.riskLevel,
    required this.category,
    required this.warningSign,
    required this.preventionTip,
  });

  final String id;
  final String title;
  final String summary;
  final LeakRiskLevel riskLevel;
  final LeakCauseCategory category;
  final String warningSign;
  final String preventionTip;
}

/// Curated list of common household and commercial gas leak causes.
const List<GasLeakCause> kGasLeakCauses = [
  GasLeakCause(
    id: 'worn-hose',
    title: 'Worn or Cracked Gas Hose',
    summary:
        'Rubber hoses harden, crack, or get chewed by pests over time, allowing gas to escape along the tubing.',
    riskLevel: LeakRiskLevel.high,
    category: LeakCauseCategory.equipment,
    warningSign: 'Visible hairline cracks, stiffness, scorch marks, or smell near the tube.',
    preventionTip:
        'Use certified reinforced hose tubing, inspect monthly, and replace before its expiry date.',
  ),
  GasLeakCause(
    id: 'faulty-regulator',
    title: 'Faulty or Loose Regulator',
    summary:
        'A worn snap-on lock, loose clamp, or damaged regulator diaphragm fails to seal cylinder pressure safely.',
    riskLevel: LeakRiskLevel.high,
    category: LeakCauseCategory.equipment,
    warningSign: 'Hissing sound or sulfur odor right after snapping the regulator onto a cylinder.',
    preventionTip:
        'Ensure the regulator clicks firmly in place and replace damaged units through an authorized dealer.',
  ),
  GasLeakCause(
    id: 'boil-over',
    title: 'Boil-Overs Extinguishing Flame',
    summary:
        'Spilled liquids or sudden drafts can extinguish a burner flame while unburned gas continues flowing.',
    riskLevel: LeakRiskLevel.high,
    category: LeakCauseCategory.behavior,
    warningSign: 'Sizzling sound followed by sudden loss of flame and lingering gas smell.',
    preventionTip:
        'Stay nearby during simmering, shield burners from strong drafts, or choose stoves with flame-failure sensors.',
  ),
  GasLeakCause(
    id: 'damaged-washer',
    title: 'Worn Valve or Rubber Washer',
    summary:
        'A torn O-ring washer inside the cylinder valve prevents an airtight seal when connecting a refill.',
    riskLevel: LeakRiskLevel.high,
    category: LeakCauseCategory.equipment,
    warningSign: 'Bubbles forming around the valve collar during a soapy-water test.',
    preventionTip:
        'Inspect the rubber washer and delivery seal during every cylinder swap; reject leaking cylinders immediately.',
  ),
  GasLeakCause(
    id: 'stove-knobs',
    title: 'Burner Knobs Left Partially Open',
    summary:
        'Knobs bumped accidentally or not turned fully to OFF slowly release unlit gas indoors.',
    riskLevel: LeakRiskLevel.medium,
    category: LeakCauseCategory.behavior,
    warningSign: 'Faint odor near the cooktop even when no burner appears lit.',
    preventionTip:
        'Turn off both burner knobs and the main regulator valve after cooking and overnight.',
  ),
  GasLeakCause(
    id: 'loose-joints',
    title: 'Loose Pipe Joints or Fittings',
    summary:
        'Thermal expansion, vibration, or cleaning pressure can gradually loosen threaded connectors and clamps.',
    riskLevel: LeakRiskLevel.medium,
    category: LeakCauseCategory.equipment,
    warningSign: 'Localized odor or bubbling soap solution at elbow joints or metal T-connectors.',
    preventionTip:
        'Check hose clamps monthly and have rigid pipelines pressure-tested by a licensed technician.',
  ),
  GasLeakCause(
    id: 'corroded-cylinder',
    title: 'Corrosion or Poor Storage',
    summary:
        'Storing cylinders in damp, salty, or hot enclosed areas weakens metal bodies and valve assemblies.',
    riskLevel: LeakRiskLevel.medium,
    category: LeakCauseCategory.environment,
    warningSign: 'Heavy rust flaking, dents near the seam, or moisture pooling at the cylinder base.',
    preventionTip:
        'Store upright on dry, ventilated surfaces away from sunlight, standing water, and open heat.',
  ),
  GasLeakCause(
    id: 'diy-repairs',
    title: 'Improper Installation or DIY Repairs',
    summary:
        'Taping leaking tubes, using uncertified adapters, or forcing jammed fittings creates sudden rupture risks.',
    riskLevel: LeakRiskLevel.high,
    category: LeakCauseCategory.behavior,
    warningSign: 'Tape patches, mismatched adapters, or stiff valve knobs that need excessive force.',
    preventionTip:
        'Never tape a gas leak — always schedule certified service professionals for repairs and new fittings.',
  ),
];
