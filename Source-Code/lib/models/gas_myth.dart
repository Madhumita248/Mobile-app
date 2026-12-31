/// Topic category for gas safety myth-busting statements.
enum MythCategory {
  detection('Detection'),
  appliances('Appliances'),
  emergency('Emergency'),
  storage('Storage');

  const MythCategory(this.label);

  final String label;
}

/// Immutable statement for the interactive Myth vs Reality section.
class GasMyth {
  const GasMyth({
    required this.id,
    required this.statement,
    required this.isMyth,
    required this.reality,
    required this.category,
  });

  final String id;
  final String statement;

  /// True if [statement] is a common misconception; false if it is a safety fact.
  final bool isMyth;

  final String reality;
  final MythCategory category;

  String get verdictLabel => isMyth ? 'MYTH' : 'REALITY';
}

/// Curated set of 8 interactive gas safety myth-busting statements.
const List<GasMyth> kGasMyths = [
  GasMyth(
    id: 'match-test',
    statement: 'You can safely check for a gas leak using a match or lighter.',
    isMyth: true,
    reality:
        'Never use an open flame to find a leak — it can ignite trapped gas instantly. Always use soapy water and watch for bubbles.',
    category: MythCategory.detection,
  ),
  GasMyth(
    id: 'blue-flame',
    statement: 'A steady blue burner flame signals clean, efficient combustion.',
    isMyth: false,
    reality:
        'Correct. A crisp blue flame means gas is mixing properly with oxygen. Persistent yellow or orange flames need servicing.',
    category: MythCategory.appliances,
  ),
  GasMyth(
    id: 'exhaust-fan-leak',
    statement: 'Switching on the exhaust fan is the fastest safe way to clear a leak.',
    isMyth: true,
    reality:
        'Electrical switches and fan motors can create tiny sparks that ignite gas. Open doors and windows naturally instead.',
    category: MythCategory.emergency,
  ),
  GasMyth(
    id: 'lpg-sinks',
    statement: 'LPG is heavier than air and tends to pool near floor level.',
    isMyth: false,
    reality:
        'True. Because propane and butane are denser than air, leaks settle low near floors and drains — keep lower vents clear.',
    category: MythCategory.detection,
  ),
  GasMyth(
    id: 'tape-hose',
    statement: 'Duct tape or electrical tape can temporarily seal a cracked gas hose.',
    isMyth: true,
    reality:
        'Tape cannot contain pressurized gas and loosens quickly. Shut off the supply and replace the certified hose immediately.',
    category: MythCategory.appliances,
  ),
  GasMyth(
    id: 'odorant-added',
    statement: 'The rotten-egg smell in cooking gas is intentionally added for safety.',
    isMyth: false,
    reality:
        'Yes. LPG and PNG are naturally odorless; suppliers add ethyl mercaptan so even small leaks are detected early by smell.',
    category: MythCategory.detection,
  ),
  GasMyth(
    id: 'horizontal-cylinder',
    statement: 'Storing spare gas cylinders lying flat saves space safely.',
    isMyth: true,
    reality:
        'Cylinders must always remain upright so the pressure relief valve vents vapor rather than liquid gas.',
    category: MythCategory.storage,
  ),
  GasMyth(
    id: 'natural-ventilation',
    statement: 'Opening doors and windows is safer than ringing a doorbell or calling indoors during a leak.',
    isMyth: false,
    reality:
        'Right. Natural ventilation disperses gas without electrical sparks. Step outside before using phones or calling for help.',
    category: MythCategory.emergency,
  ),
];
