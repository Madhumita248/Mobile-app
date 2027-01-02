/// A response choice within a fictional gas emergency scenario.
class ScenarioChoice {
  const ScenarioChoice({
    required this.label,
    required this.isRecommended,
    required this.outcome,
    required this.explanation,
  });

  final String label;
  final bool isRecommended;
  final String outcome;
  final String explanation;
}

/// A fictional gas emergency scenario used for decision-making practice.
class EmergencyScenario {
  const EmergencyScenario({
    required this.id,
    required this.title,
    required this.setting,
    required this.difficulty,
    required this.situation,
    required this.choices,
  });

  final String id;
  final String title;
  final String setting;
  final String difficulty;
  final String situation;
  final List<ScenarioChoice> choices;
}

/// Bundled fictional gas emergency scenarios for offline learning.
const List<EmergencyScenario> kEmergencyScenarios = [
  EmergencyScenario(
    id: 'scenario-night-odor',
    title: 'Late-Night Kitchen Odor',
    setting: 'Home Kitchen',
    difficulty: 'Essential',
    situation:
        'You walk into a dark kitchen at 11 PM and notice a strong sulfur '
        '(rotten-egg) smell near the stove.',
    choices: [
      ScenarioChoice(
        label: 'Turn on the kitchen light to inspect the hose.',
        isRecommended: false,
        outcome: 'High ignition risk.',
        explanation:
            'Electric switches can spark and ignite accumulated gas. Never toggle lights or fans during a suspected leak.',
      ),
      ScenarioChoice(
        label:
            'Leave lights off, open windows if safe, turn off the regulator, and evacuate to call 1906.',
        isRecommended: true,
        outcome: 'Safest emergency response.',
        explanation:
            'Avoiding sparks, stopping gas flow only if safe, ventilating, and calling from fresh air protects everyone.',
      ),
      ScenarioChoice(
        label: 'Spray room freshener and go back to sleep.',
        isRecommended: false,
        outcome: 'Dangerous delay.',
        explanation:
            'Masking the odor leaves leaking gas trapped indoors, increasing fire, explosion, and health risks.',
      ),
    ],
  ),
  EmergencyScenario(
    id: 'scenario-regulator-hiss',
    title: 'Hissing Regulator Swap',
    setting: 'Utility Balcony',
    difficulty: 'Intermediate',
    situation:
        'Right after connecting a new LPG cylinder, you hear a faint hissing '
        'sound around the regulator neck.',
    choices: [
      ScenarioChoice(
        label: 'Wrap cloth tape tightly around the regulator to seal it.',
        isRecommended: false,
        outcome: 'Makeshift fix fails.',
        explanation:
            'Tape cannot safely hold pressurized gas. It hides the leak while allowing gas to keep escaping.',
      ),
      ScenarioChoice(
        label: 'Strike a match briefly to find the exact leak spot.',
        isRecommended: false,
        outcome: 'Severe fire hazard.',
        explanation:
            'Never use an open flame to test for gas leaks. Always use soapy water to check for bubbles instead.',
      ),
      ScenarioChoice(
        label:
            'Remove the regulator, keep the area ventilated, and contact the gas distributor for replacement.',
        isRecommended: true,
        outcome: 'Properly isolates the fault.',
        explanation:
            'Disconnecting a leaking regulator stops the hazard and lets a trained technician replace the faulty seal or valve.',
      ),
    ],
  ),
  EmergencyScenario(
    id: 'scenario-closed-room',
    title: 'Headaches in a Closed Room',
    setting: 'Apartment Bedroom',
    difficulty: 'Intermediate',
    situation:
        'On a chilly night, someone runs an unvented gas heater with all '
        'windows shut. Two family members suddenly feel dizzy and nauseated.',
    choices: [
      ScenarioChoice(
        label: 'Turn off the heater, open doors/windows, and move everyone into fresh air immediately.',
        isRecommended: true,
        outcome: 'Prevents severe CO poisoning.',
        explanation:
            'Dizziness and nausea in a closed room with gas flames are warning signs of carbon monoxide buildup.',
      ),
      ScenarioChoice(
        label: 'Keep windows closed so the room stays warm while they rest.',
        isRecommended: false,
        outcome: 'Life-threatening CO exposure.',
        explanation:
            'Without fresh air, toxic carbon monoxide continues to rise and can quickly cause unconsciousness.',
      ),
      ScenarioChoice(
        label: 'Ignore it because there is no rotten-egg smell.',
        isRecommended: false,
        outcome: 'Misses a silent hazard.',
        explanation:
            'Carbon monoxide is completely colorless and odorless—you cannot rely on smell to detect it.',
      ),
    ],
  ),
  EmergencyScenario(
    id: 'scenario-cafe-leak',
    title: 'Busy Cafe Line Leak',
    setting: 'Commercial Kitchen',
    difficulty: 'Advanced',
    situation:
        'During lunch rush at a small cafe, a staff member smells gas behind '
        'the main burner line while customers are still seated nearby.',
    choices: [
      ScenarioChoice(
        label: 'Keep cooking to finish pending orders before checking.',
        isRecommended: false,
        outcome: 'Puts staff and guests at risk.',
        explanation:
            'Active burners next to a leaking line can trigger a flash fire within seconds.',
      ),
      ScenarioChoice(
        label: 'Shut off main burners and gas supply if safe, calmly evacuate everyone, and call emergency services.',
        isRecommended: true,
        outcome: 'Protects staff and customers.',
        explanation:
            'Clear, calm evacuation and stopping the main supply (when safe) followed by professional inspection is the right protocol.',
      ),
      ScenarioChoice(
        label: 'Ask an employee to unplug the electric fryer right next to the leak.',
        isRecommended: false,
        outcome: 'Spark hazard near leaking gas.',
        explanation:
            'Unplugging high-load appliances can generate an electrical arc that ignites gas vapors.',
      ),
    ],
  ),
];
