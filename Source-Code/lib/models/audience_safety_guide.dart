/// Target audience for simplified gas safety education.
enum AudienceGroup {
  children('Children', 'Simple & kid-friendly rules'),
  elderly('Elderly', 'Clear, easy-to-read guidance'),
  workplaces('Workplaces', 'Staff & commercial kitchen safety');

  const AudienceGroup(this.label, this.subtitle);

  final String label;
  final String subtitle;
}

/// A single easy-to-scan Do or Avoid safety rule.
class AudienceRule {
  const AudienceRule({
    required this.title,
    required this.description,
    required this.isDo,
  });

  final String title;
  final String description;
  final bool isDo;
}

/// Tailored simplified gas safety guide for a specific [AudienceGroup].
class AudienceSafetyGuide {
  const AudienceSafetyGuide({
    required this.group,
    required this.heroTitle,
    required this.heroSummary,
    required this.goldenRule,
    required this.quickSteps,
    required this.rules,
    required this.readinessItems,
  });

  final AudienceGroup group;
  final String heroTitle;
  final String heroSummary;
  final String goldenRule;
  final List<String> quickSteps;
  final List<AudienceRule> rules;
  final List<String> readinessItems;
}

/// Curated simplified safety education for children, elderly users, and workplaces.
const List<AudienceSafetyGuide> kAudienceSafetyGuides = [
  AudienceSafetyGuide(
    group: AudienceGroup.children,
    heroTitle: 'Gas Safety for Kids',
    heroSummary:
        'Easy rules to remember in the kitchen so everyone stays safe and happy.',
    goldenRule: 'STOP, DON’T TOUCH, AND TELL AN ADULT right away!',
    quickSteps: [
      'If something smells like rotten eggs, stop playing near the kitchen.',
      'Do not touch stove knobs, lighters, matches, or light switches.',
      'Walk calmly outside to fresh air with your family.',
      'Tell a parent, teacher, or trusted grown-up what you smelled or heard.',
    ],
    rules: [
      AudienceRule(
        title: 'Ask before entering the kitchen',
        description: 'Grown-ups can show you where the safe zone is when cooking.',
        isDo: true,
      ),
      AudienceRule(
        title: 'Tell an adult about strange sounds',
        description: 'A hissing sound near the gas cylinder means get help right away.',
        isDo: true,
      ),
      AudienceRule(
        title: 'Never turn stove knobs',
        description: 'Even when no fire is on, turning knobs can let invisible gas out.',
        isDo: false,
      ),
      AudienceRule(
        title: 'Never play with matches or lighters',
        description: 'Sparks and flames belong only with trained adults.',
        isDo: false,
      ),
    ],
    readinessItems: [
      'I know who to tell if I smell gas.',
      'I know which door leads straight outside.',
      'I know stove knobs and cylinders are off-limits.',
    ],
  ),
  AudienceSafetyGuide(
    group: AudienceGroup.elderly,
    heroTitle: 'Safe & Simple Kitchen Guide',
    heroSummary:
        'Clear, stress-free habits designed for comfortable daily cooking and peace of mind.',
    goldenRule:
        'Keep one emergency number close to the phone and never rush around gas valves.',
    quickSteps: [
      'If you suspect a leak, step slowly to the nearest door or window and open it.',
      'Turn off the regulator only if it is easy to reach without bending or straining.',
      'Do not switch lights or fans on or off.',
      'Go outside and call a family member, neighbor, or your gas helpline.',
    ],
    rules: [
      AudienceRule(
        title: 'Use a large-print helpline card',
        description: 'Keep emergency numbers near the door and saved as speed dial #1.',
        isDo: true,
      ),
      AudienceRule(
        title: 'Ask for help with cylinder swaps',
        description: 'Have a family member or authorized delivery staff lift and fit heavy cylinders.',
        isDo: true,
      ),
      AudienceRule(
        title: 'Don’t rely on smell alone',
        description: 'Sense of smell can fade over time — consider a gas/CO alarm and regular checks.',
        isDo: false,
      ),
      AudienceRule(
        title: 'Avoid loose sleeves near flames',
        description: 'Roll up wide cuffs or scarves before lighting the burner.',
        isDo: false,
      ),
    ],
    readinessItems: [
      'Emergency numbers are saved in big print or speed dial.',
      'A trusted helper assists with monthly hose checks.',
      'The kitchen has good lighting and clear walking paths.',
    ],
  ),
  AudienceSafetyGuide(
    group: AudienceGroup.workplaces,
    heroTitle: 'Workplace & Commercial Safety',
    heroSummary:
        'Practical protocols for restaurants, canteens, hostels, and shared workshops.',
    goldenRule:
        'Every shift member must know the main shut-off valve location and evacuation route.',
    quickSteps: [
      'Close the nearest appliance valve and main manifold/isolation valve if safe.',
      'Extinguish nearby open flames and trigger the workplace alert protocol.',
      'Stop non-essential electrical switching and open ventilation louvers.',
      'Evacuate staff and guests to the assembly point before calling emergency services.',
    ],
    rules: [
      AudienceRule(
        title: 'Log shift handover checks',
        description: 'Confirm all burners, pilot lights, and main valves are OFF at closing.',
        isDo: true,
      ),
      AudienceRule(
        title: 'Label valves and keep cages locked',
        description: 'Store spare cylinders upright in ventilated outdoor cages away from heat.',
        isDo: true,
      ),
      AudienceRule(
        title: 'Never bypass safety interlocks',
        description: 'Do not tamper with flame-failure sensors, regulators, or exhaust hoods.',
        isDo: false,
      ),
      AudienceRule(
        title: 'Never block exits or valves',
        description: 'Keep boxes, mop buckets, and carts clear of shut-off points at all times.',
        isDo: false,
      ),
    ],
    readinessItems: [
      'Main shut-off valve is clearly labeled and unobstructed.',
      'Emergency drill & contact sheet are posted for all shifts.',
      'Certified hoses and extinguishers pass scheduled inspection.',
    ],
  ),
];
