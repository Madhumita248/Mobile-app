/// Visual scene identifier rendered by [WarningSignIllustration].
enum WarningSignVisual {
  odor,
  sound,
  flame,
  bubbles,
  soot,
  symptoms,
}

/// Urgency level indicating how quickly a user should respond to a sign.
enum WarningUrgency {
  immediate('Immediate Action'),
  inspectSoon('Inspect Soon');

  const WarningUrgency(this.label);

  final String label;
}

/// Educational model describing a physical, visual, or sensory gas leak warning sign.
class GasWarningSign {
  const GasWarningSign({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.explanation,
    required this.whatToDo,
    required this.urgency,
    required this.visual,
  });

  final String id;
  final String title;
  final String subtitle;
  final String explanation;
  final String whatToDo;
  final WarningUrgency urgency;
  final WarningSignVisual visual;
}

/// Curated catalog of six illustrated gas leak warning signs.
const List<GasWarningSign> kGasWarningSigns = [
  GasWarningSign(
    id: 'sulfur-odor',
    title: 'Rotten-Egg or Sulfur Odor',
    subtitle: 'Strong sharp smell near stoves, valves, or floors.',
    explanation:
        'LPG and PNG are naturally odorless, so suppliers add ethyl mercaptan so even tiny leaks smell unmistakable right away.',
    whatToDo:
        'Turn off the regulator, open doors and windows, avoid switches, and step outside immediately.',
    urgency: WarningUrgency.immediate,
    visual: WarningSignVisual.odor,
  ),
  GasWarningSign(
    id: 'hissing-sound',
    title: 'Hissing or Whistling Sound',
    subtitle: 'Continuous escaping-air noise near a fitting.',
    explanation:
        'Pressurized gas escaping through a cracked hose, loose clamp, or worn valve often produces a faint or sharp hiss.',
    whatToDo:
        'Do not touch electrical switches. Shut off the main supply valve if safely reachable and evacuate.',
    urgency: WarningUrgency.immediate,
    visual: WarningSignVisual.sound,
  ),
  GasWarningSign(
    id: 'soapy-bubbles',
    title: 'Bubbles in Soapy Water',
    subtitle: 'Growing foam bubbles during a safe joint check.',
    explanation:
        'When soapy water is brushed onto a regulator, collar, or hose joint, escaping gas pushes outward and forms repeating bubbles.',
    whatToDo:
        'Keep the cylinder off, disconnect the faulty line if safe, and call an authorized gas technician.',
    urgency: WarningUrgency.immediate,
    visual: WarningSignVisual.bubbles,
  ),
  GasWarningSign(
    id: 'yellow-flame',
    title: 'Yellow or Orange Flame',
    subtitle: 'Burners flicker lazily instead of burning crisp blue.',
    explanation:
        'A steady blue flame means clean combustion. Persistent yellow or orange flames indicate blocked ports or poor airflow risking CO buildup.',
    whatToDo:
        'Open kitchen windows, stop cooking if flames flicker wildly, and schedule burner cleaning/service.',
    urgency: WarningUrgency.inspectSoon,
    visual: WarningSignVisual.flame,
  ),
  GasWarningSign(
    id: 'black-soot',
    title: 'Black Soot on Cookware',
    subtitle: 'Dark carbon marks forming on pots or stove grates.',
    explanation:
        'Incomplete combustion leaves powdery black residue on pans, burners, or walls around gas heaters and ranges.',
    whatToDo:
        'Check room ventilation, turn off worn burners, and have gas pressure and air inlets inspected soon.',
    urgency: WarningUrgency.inspectSoon,
    visual: WarningSignVisual.soot,
  ),
  GasWarningSign(
    id: 'physical-symptoms',
    title: 'Dizziness, Headache, or Nausea',
    subtitle: 'Sudden symptoms shared by people in the same room.',
    explanation:
        'Trapped gas or carbon monoxide reduces oxygen availability and affects breathing quickly, especially in closed kitchens.',
    whatToDo:
        'Move everyone into fresh air immediately, ventilate the home, and seek medical help if symptoms persist.',
    urgency: WarningUrgency.immediate,
    visual: WarningSignVisual.symptoms,
  ),
];
