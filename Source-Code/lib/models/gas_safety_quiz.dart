/// Categories for interactive gas safety multiple-choice quizzes.
enum QuizCategory {
  leakDetection('Leak Detection'),
  emergency('Emergency'),
  prevention('Prevention'),
  appliances('Appliances');

  const QuizCategory(this.label);

  final String label;
}

/// A single multiple-choice question in a gas safety quiz.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

/// A themed collection of multiple-choice gas safety questions.
class GasSafetyQuiz {
  const GasSafetyQuiz({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.difficulty,
    required this.questions,
  });

  final String id;
  final String title;
  final String description;
  final QuizCategory category;
  final String difficulty;
  final List<QuizQuestion> questions;
}

/// Bundled gas safety quizzes available completely offline.
const List<GasSafetyQuiz> kGasSafetyQuizzes = [
  GasSafetyQuiz(
    id: 'quiz-leak-detection',
    title: 'Leak Detection Basics',
    description:
        'Identify odors, sounds, flame clues, and safe ways to spot a leak early.',
    category: QuizCategory.leakDetection,
    difficulty: 'Beginner',
    questions: [
      QuizQuestion(
        id: 'ld-1',
        question: 'Why does LPG smell like rotten eggs or sulfur?',
        options: [
          'It naturally smells that way when compressed',
          'A harmless odorant is added so leaks are easy to detect',
          'The cylinder metal reacts with moisture inside',
          'Old burners always produce that odor',
        ],
        correctIndex: 1,
        explanation:
            'Pure LPG is odorless. Suppliers add ethyl mercaptan so even a small leak can be smelled quickly.',
      ),
      QuizQuestion(
        id: 'ld-2',
        question: 'Which gas burner flame indicates healthy, complete combustion?',
        options: [
          'Large flickering yellow flame',
          'Orange smoky flame',
          'Steady blue flame',
          'Red sputtering flame',
        ],
        correctIndex: 2,
        explanation:
            'A steady blue flame means gas is burning cleanly with enough oxygen. Yellow or orange flames can signal poor combustion.',
      ),
      QuizQuestion(
        id: 'ld-3',
        question: 'What is the safest way to check a suspected hose connection for a small leak?',
        options: [
          'Pass a lit match slowly near the joint',
          'Brush soapy water on the joint and watch for bubbles',
          'Use a phone flashlight right inside the burner',
          'Smell directly against the valve for 30 seconds',
        ],
        correctIndex: 1,
        explanation:
            'Soapy water forms bubbles at the exact point of a leak without creating an ignition risk.',
      ),
      QuizQuestion(
        id: 'ld-4',
        question: 'Where does leaking LPG tend to collect first?',
        options: [
          'Near the ceiling',
          'Along the floor and low-lying corners',
          'Inside upper kitchen cabinets',
          'Outside the roofline only',
        ],
        correctIndex: 1,
        explanation:
            'LPG is heavier than air, so it pools near the floor, drains, and lower cabinets.',
      ),
      QuizQuestion(
        id: 'ld-5',
        question: 'Which physical clue can signal a hidden gas leak?',
        options: [
          'A faint hissing sound near the regulator or hose',
          'Water boiling faster than usual',
          'A cold stainless-steel countertop',
          'A quiet exhaust fan',
        ],
        correctIndex: 0,
        explanation:
            'A hissing sound near pipes, hoses, or the cylinder valve can indicate pressurized gas escaping.',
      ),
    ],
  ),
  GasSafetyQuiz(
    id: 'quiz-emergency-response',
    title: 'Emergency Leak Response',
    description:
        'Practice the critical do\'s and don\'ts when you smell gas or hear hissing.',
    category: QuizCategory.emergency,
    difficulty: 'Essential',
    questions: [
      QuizQuestion(
        id: 'er-1',
        question: 'What should you AVOID doing when you smell gas indoors?',
        options: [
          'Leaving the room calmly',
          'Opening doors and windows for ventilation',
          'Flipping electric light switches or using the exhaust fan',
          'Warning other household members',
        ],
        correctIndex: 2,
        explanation:
            'Electrical switches can create a spark that ignites leaking gas. Leave them as they are.',
      ),
      QuizQuestion(
        id: 'er-2',
        question: 'Where should you make an emergency phone call if a leak is suspected?',
        options: [
          'Right next to the stove',
          'Inside the kitchen doorway',
          'From a safe distance outdoors in fresh air',
          'Inside a closed bathroom',
        ],
        correctIndex: 2,
        explanation:
            'Move everyone outside to fresh air first, then call emergency services or your gas helpline.',
      ),
      QuizQuestion(
        id: 'er-3',
        question: 'Which national LPG emergency helpline number operates across India?',
        options: ['1906', '1800', '104', '141'],
        correctIndex: 0,
        explanation:
            '1906 is the 24x7 national LPG emergency helpline number in India.',
      ),
      QuizQuestion(
        id: 'er-4',
        question: 'If it is safe and quick to reach the cylinder, what should you turn off?',
        options: [
          'The refrigerator switch',
          'The gas regulator knob',
          'The kitchen light switch',
          'The microwave door',
        ],
        correctIndex: 1,
        explanation:
            'Turn off the regulator knob to stop the gas flow only if you can do so safely without delaying evacuation.',
      ),
      QuizQuestion(
        id: 'er-5',
        question: 'When is it safe to start using gas again after a suspected leak?',
        options: [
          'Five minutes after opening one window',
          'After spraying air freshener to mask the odor',
          'Only after a qualified technician inspects and clears the system',
          'As soon as the burner clicks once',
        ],
        correctIndex: 2,
        explanation:
            'Never relight appliances until a trained technician confirms the leak is fixed and the area is ventilated.',
      ),
    ],
  ),
  GasSafetyQuiz(
    id: 'quiz-prevention',
    title: 'Everyday Prevention Habits',
    description:
        'Test your knowledge of daily, monthly, and yearly habits that stop leaks before they happen.',
    category: QuizCategory.prevention,
    difficulty: 'Intermediate',
    questions: [
      QuizQuestion(
        id: 'pr-1',
        question: 'What is a good nightly habit after finishing dinner?',
        options: [
          'Leave the regulator on overnight for convenience',
          'Turn off the cylinder regulator knob and stove knobs',
          'Cover the stove with a plastic sheet while warm',
          'Close all kitchen windows tightly',
        ],
        correctIndex: 1,
        explanation:
            'Turning off both the stove and regulator knobs reduces overnight leak risk.',
      ),
      QuizQuestion(
        id: 'pr-2',
        question: 'How should an LPG cylinder always be stored?',
        options: [
          'Lying flat on its side to save space',
          'Upright in a well-ventilated area away from direct heat',
          'Inside a sealed wooden cupboard with no airflow',
          'Directly next to the oven vent',
        ],
        correctIndex: 1,
        explanation:
            'Cylinders must remain upright and ventilated so the safety valve works properly and gas cannot accumulate.',
      ),
      QuizQuestion(
        id: 'pr-3',
        question: 'How often should you inspect the rubber gas hose for cracks or brittleness?',
        options: [
          'Only when you buy a new stove',
          'Regularly every month and replace it before its expiry date',
          'Once every 10 years',
          'Never, hoses do not wear out',
        ],
        correctIndex: 1,
        explanation:
            'Hoses degrade over time from heat and oil. Regular checks and timely replacement prevent sudden leaks.',
      ),
      QuizQuestion(
        id: 'pr-4',
        question: 'Why is cross-ventilation important in a kitchen using gas?',
        options: [
          'It keeps cookware shiny',
          'It clears fumes, moisture, and prevents carbon monoxide buildup',
          'It makes the cylinder heavier',
          'It stops spices from losing flavor',
        ],
        correctIndex: 1,
        explanation:
            'Fresh airflow supports complete combustion and disperses any accidental buildup of harmful gases.',
      ),
      QuizQuestion(
        id: 'pr-5',
        question: 'What should you keep clear of the gas stove area?',
        options: [
          'Ceramic tiles',
          'Curtains, dish towels, paper rolls, and aerosol sprays',
          'A metal ladle rest',
          'A stainless-steel kettle',
        ],
        correctIndex: 1,
        explanation:
            'Flammable items near open burners can catch fire quickly from drafts or flare-ups.',
      ),
    ],
  ),
  GasSafetyQuiz(
    id: 'quiz-appliances',
    title: 'Safe Appliances & Cylinders',
    description:
        'Check what you know about regulators, seals, ventilation, and safe cylinder swaps.',
    category: QuizCategory.appliances,
    difficulty: 'Intermediate',
    questions: [
      QuizQuestion(
        id: 'ap-1',
        question: 'What should you check when accepting a replacement LPG cylinder?',
        options: [
          'Only the paint color',
          'That the safety cap/seal is intact and there is no odor or dent',
          'Whether it rolls smoothly on its side',
          'That the expiry date is rubbed off',
        ],
        correctIndex: 1,
        explanation:
            'Always inspect the tamper-evident seal, check for damage or leaks, and verify the hydro-test date.',
      ),
      QuizQuestion(
        id: 'ap-2',
        question: 'What is the safest position for a gas stove relative to the LPG cylinder?',
        options: [
          'Below the level of the cylinder valve',
          'On a raised platform above the cylinder',
          'Directly touching the cylinder body',
          'In a separate sealed closet',
        ],
        correctIndex: 1,
        explanation:
            'Keeping the stove higher than the cylinder prevents liquid gas from entering the burner line.',
      ),
      QuizQuestion(
        id: 'ap-3',
        question: 'Which hose type is recommended for safer long-term LPG connections?',
        options: [
          'Any thin garden hose',
          'Certified steel-braided or ISI-marked LPG hose',
          'Electrical insulation tubing',
          'Standard clear aquarium tubing',
        ],
        correctIndex: 1,
        explanation:
            'Always use certified LPG hoses rated for gas pressure, heat resistance, and durability.',
      ),
      QuizQuestion(
        id: 'ap-4',
        question: 'If a regulator feels loose or leaks after connecting, what should you do?',
        options: [
          'Wrap tape tightly around it and keep cooking',
          'Remove it, keep the area ventilated, and contact your gas distributor',
          'Hit it gently with a spoon to seat it',
          'Ignite a burner to burn off the extra gas',
        ],
        correctIndex: 1,
        explanation:
            'Never use tape or makeshift fixes on a leaking regulator or valve—replace faulty equipment immediately.',
      ),
      QuizQuestion(
        id: 'ap-5',
        question: 'Why should you never use unvented gas burners to heat a closed bedroom?',
        options: [
          'It can cause dangerous carbon monoxide buildup and oxygen depletion',
          'It makes the pillows dusty',
          'It cools the room too quickly',
          'It turns blue flames green',
        ],
        correctIndex: 0,
        explanation:
            'Burning gas in a closed room consumes oxygen and can produce odorless, toxic carbon monoxide.',
      ),
    ],
  ),
];
