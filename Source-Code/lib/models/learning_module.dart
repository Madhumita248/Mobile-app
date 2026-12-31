/// Difficulty level badge for a GasGuard learning module.
enum ModuleDifficulty {
  beginner('Beginner'),
  intermediate('Intermediate'),
  essential('Essential');

  const ModuleDifficulty(this.label);

  final String label;
}

/// Visual theme key mapping a module to its icon and accent color.
enum ModuleThemeKey {
  basics,
  detection,
  prevention,
  emergency,
}

/// Single bite-sized lesson with an embedded interactive quick-check question.
class ModuleLesson {
  const ModuleLesson({
    required this.id,
    required this.title,
    required this.body,
    required this.keyPoint,
    required this.checkQuestion,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String title;
  final String body;
  final String keyPoint;
  final String checkQuestion;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// Short interactive course grouping related gas safety lessons.
class LearningModule {
  const LearningModule({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.difficulty,
    required this.durationMinutes,
    required this.themeKey,
    required this.lessons,
  });

  final String id;
  final String title;
  final String subtitle;
  final ModuleDifficulty difficulty;
  final int durationMinutes;
  final ModuleThemeKey themeKey;
  final List<ModuleLesson> lessons;

  int get lessonCount => lessons.length;
}

/// Curated catalog of 4 short interactive gas safety learning modules.
const List<LearningModule> kLearningModules = [
  LearningModule(
    id: 'gas-basics',
    title: 'Gas Basics & Properties',
    subtitle: 'Understand LPG, PNG, odorants, and how gas moves indoors.',
    difficulty: ModuleDifficulty.beginner,
    durationMinutes: 4,
    themeKey: ModuleThemeKey.basics,
    lessons: [
      ModuleLesson(
        id: 'basics-1',
        title: 'LPG vs PNG Supply',
        body:
            'LPG (propane and butane) is stored as pressurized liquid inside steel cylinders, while PNG (mainly methane) is delivered continuously through underground pipelines.',
        keyPoint: 'Always know whether your home uses cylinder valves (LPG) or a meter isolation valve (PNG).',
        checkQuestion: 'How is PNG typically supplied to homes?',
        options: [
          'Pressurized steel cylinders',
          'Underground metered pipelines',
          'Open jerry cans',
        ],
        correctIndex: 1,
        explanation: 'PNG is Piped Natural Gas delivered through metered pipelines rather than portable cylinders.',
      ),
      ModuleLesson(
        id: 'basics-2',
        title: 'Why Gas Smells Like Rotten Eggs',
        body:
            'Both LPG and PNG are naturally colorless and odorless. Suppliers intentionally add a harmless sulfur compound called ethyl mercaptan so leaks are noticeable immediately.',
        keyPoint: 'A sharp sulfur smell is your earliest built-in leak warning system.',
        checkQuestion: 'Why do gas suppliers add ethyl mercaptan?',
        options: [
          'To make the flame hotter',
          'To keep gas liquid inside pipes',
          'To make leaks detectable by smell',
        ],
        correctIndex: 2,
        explanation: 'Because fuel gases are odorless, ethyl mercaptan gives them a distinct odor for early leak detection.',
      ),
      ModuleLesson(
        id: 'basics-3',
        title: 'Heavier vs Lighter Than Air',
        body:
            'LPG is heavier than air, so leaking gas sinks and pools along floors and drains. PNG and CNG are lighter than air, so they rise toward ceilings and upper vents.',
        keyPoint: 'Keep floor-level vents clear for LPG and upper windows clear for PNG.',
        checkQuestion: 'Where does leaking LPG tend to gather first?',
        options: [
          'Near the floor and low drains',
          'Inside ceiling light fixtures',
          'Equally outside the building',
        ],
        correctIndex: 0,
        explanation: 'LPG is denser than air, so it settles low near floors and unventilated lower cabinets.',
      ),
    ],
  ),
  LearningModule(
    id: 'leak-detection',
    title: 'Leak Detection & Signs',
    subtitle: 'Spot odor, sound, flame changes, and test joints safely.',
    difficulty: ModuleDifficulty.essential,
    durationMinutes: 5,
    themeKey: ModuleThemeKey.detection,
    lessons: [
      ModuleLesson(
        id: 'detect-1',
        title: 'Safe Soapy-Water Check',
        body:
            'Brush mild soapy water along the regulator collar, hose clamps, and fittings. Repeating bubbles show exactly where pressurized gas is escaping without creating any spark.',
        keyPoint: 'Use soapy water for leak checks — never a match or lighter.',
        checkQuestion: 'What is the safest home method to check a joint for a small leak?',
        options: [
          'Wave a lit match near the valve',
          'Apply soapy water and watch for bubbles',
          'Toggle the kitchen exhaust fan',
        ],
        correctIndex: 1,
        explanation: 'Soapy water bubbles harmlessly when gas escapes, whereas flames or switches can ignite it.',
      ),
      ModuleLesson(
        id: 'detect-2',
        title: 'Reading Burner Flame Color',
        body:
            'A steady blue flame means gas is mixing properly with oxygen. Persistent yellow or orange flames or black soot on cookware indicate incomplete combustion and carbon monoxide risk.',
        keyPoint: 'Blue means clean combustion; yellow/soot means ventilate and service.',
        checkQuestion: 'What does a persistent yellow flame with black soot suggest?',
        options: [
          'Perfectly clean combustion',
          'The cylinder is completely empty',
          'Incomplete combustion needing servicing',
        ],
        correctIndex: 2,
        explanation: 'Yellow flames and soot indicate blocked burner ports or poor airflow, risking CO buildup.',
      ),
      ModuleLesson(
        id: 'detect-3',
        title: 'Recognizing Health Clues',
        body:
            'Carbon monoxide has no smell or color. Sudden headache, dizziness, nausea, or drowsiness shared by people in the same room can signal trapped gas or poor combustion.',
        keyPoint: 'Step into fresh air immediately if anyone feels suddenly dizzy indoors.',
        checkQuestion: 'Why is Carbon Monoxide (CO) especially dangerous?',
        options: [
          'It smells strongly like peppermint',
          'It is colorless and odorless',
          'It freezes appliances instantly',
        ],
        correctIndex: 1,
        explanation: 'CO cannot be seen or smelled, making ventilation, flame checks, and detectors vital.',
      ),
    ],
  ),
  LearningModule(
    id: 'daily-prevention',
    title: 'Everyday Prevention',
    subtitle: 'Build safe habits for storage, hoses, and cylinder swaps.',
    difficulty: ModuleDifficulty.intermediate,
    durationMinutes: 4,
    themeKey: ModuleThemeKey.prevention,
    lessons: [
      ModuleLesson(
        id: 'prev-1',
        title: 'Upright Storage & Airflow',
        body:
            'Store active and spare cylinders upright on a flat, dry floor with good ventilation. Keep them away from direct sunlight, stoves, and electrical outlets, with safety caps on spares.',
        keyPoint: 'Never lay a gas cylinder flat or store it in a sealed cupboard.',
        checkQuestion: 'How should a spare LPG cylinder be stored?',
        options: [
          'Upright with safety cap in a ventilated area',
          'Lying flat inside a closed cabinet',
          'Next to a warm water heater',
        ],
        correctIndex: 0,
        explanation: 'Upright storage ensures the valve vents vapor properly and avoids moisture or heat buildup.',
      ),
      ModuleLesson(
        id: 'prev-2',
        title: 'Caring for Hoses & Clamps',
        body:
            'Inspect rubber tubing monthly for cracks, stiffness, or chew marks. Keep metal clamps snug on both ends and replace certified hoses before their printed expiry date.',
        keyPoint: 'Replace worn hoses — never patch a leaking tube with tape.',
        checkQuestion: 'What should you do if you spot a hairline crack in a gas hose?',
        options: [
          'Wrap it tightly with electrical tape',
          'Shut off gas and replace the certified hose',
          'Paint over the crack to seal it',
        ],
        correctIndex: 1,
        explanation: 'Tape cannot safely hold pressurized gas; damaged hoses must be replaced promptly.',
      ),
      ModuleLesson(
        id: 'prev-3',
        title: 'Safe Refill Swap Routine',
        body:
            'Extinguish all nearby flames before disconnecting an empty cylinder. On the new refill, check the tamper-evident seal, retest date, and rubber O-ring washer before locking the regulator.',
        keyPoint: 'Every cylinder swap deserves a 30-second seal and washer check.',
        checkQuestion: 'What should you verify before snapping the regulator onto a refill?',
        options: [
          'That the stove burner is lit',
          'The delivery seal and rubber washer condition',
          'That all kitchen windows are locked shut',
        ],
        correctIndex: 1,
        explanation: 'Checking the intact seal and rubber O-ring prevents leaks immediately after swapping.',
      ),
    ],
  ),
  LearningModule(
    id: 'emergency-response',
    title: 'Emergency Response',
    subtitle: 'Master the critical first 60 seconds during a suspected leak.',
    difficulty: ModuleDifficulty.essential,
    durationMinutes: 4,
    themeKey: ModuleThemeKey.emergency,
    lessons: [
      ModuleLesson(
        id: 'emerg-1',
        title: 'Shut Off & Ventilate',
        body:
            'If you smell gas, stay calm and turn off the regulator or main isolation valve plus all burner knobs. Open doors and windows wide to let fresh air disperse trapped gas naturally.',
        keyPoint: 'Cut the gas supply first, then open natural airflow.',
        checkQuestion: 'What is the safest way to clear gas from a kitchen?',
        options: [
          'Open doors and windows wide',
          'Switch on the ceiling fan',
          'Turn on the exhaust fan immediately',
        ],
        correctIndex: 0,
        explanation: 'Natural cross-ventilation clears gas safely without any risk of electrical sparks.',
      ),
      ModuleLesson(
        id: 'emerg-2',
        title: 'Zero Sparks Policy',
        body:
            'Do not flip light switches, unplug appliances, press doorbells, or use mobile phones inside a gas-filled room. Even tiny hidden relay sparks can ignite accumulated gas.',
        keyPoint: 'Leave every electrical switch exactly as it is.',
        checkQuestion: 'What should you do with kitchen lights during a suspected leak?',
        options: [
          'Turn them on to inspect the pipe',
          'Switch them off right away',
          'Leave switches untouched',
        ],
        correctIndex: 2,
        explanation: 'Both flipping a switch ON and OFF can create a tiny spark inside the wall switch.',
      ),
      ModuleLesson(
        id: 'emerg-3',
        title: 'Evacuate & Call for Help',
        body:
            'Guide everyone calmly outside to open air and keep exits clear. Only once you are at a safe distance outdoors should you dial your gas distributor helpline or emergency services.',
        keyPoint: 'Make emergency calls from outside — never from inside the leak zone.',
        checkQuestion: 'Where should you place your emergency call during a major leak?',
        options: [
          'Next to the leaking cylinder',
          'Outside at a safe distance in fresh air',
          'Inside the adjacent bedroom',
        ],
        correctIndex: 1,
        explanation: 'Evacuating first protects everyone and prevents potential sparks near trapped gas.',
      ),
    ],
  ),
];
