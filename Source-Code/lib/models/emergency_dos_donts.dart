/// Stage or situation for an emergency Do or Don't guideline.
enum EmergencyGuidelineCategory {
  leakResponse('Leak Response'),
  electrical('Sparks & Power'),
  evacuation('Evacuation'),
  recovery('After Incident');

  const EmergencyGuidelineCategory(this.label);

  final String label;
}

/// Concise emergency safety rule categorized as a DO (`isDo == true`) or DON'T.
class EmergencyGuideline {
  const EmergencyGuideline({
    required this.id,
    required this.title,
    required this.reason,
    required this.category,
    required this.isDo,
  });

  final String id;
  final String title;
  final String reason;
  final EmergencyGuidelineCategory category;
  final bool isDo;
}

/// Quick-reference catalog of 12 critical emergency DO's and DON'Ts.
const List<EmergencyGuideline> kEmergencyGuidelines = [
  EmergencyGuideline(
    id: 'do-shut-valve',
    title: 'Close the regulator or main valve',
    reason: 'Stopping gas flow at the source limits indoor buildup immediately.',
    category: EmergencyGuidelineCategory.leakResponse,
    isDo: true,
  ),
  EmergencyGuideline(
    id: 'dont-flame-check',
    title: 'Do not use a match or lighter',
    reason: 'Even a tiny flame can ignite accumulated gas instantaneously.',
    category: EmergencyGuidelineCategory.leakResponse,
    isDo: false,
  ),
  EmergencyGuideline(
    id: 'do-ventilate',
    title: 'Open all doors and windows wide',
    reason: 'Natural cross-ventilation clears both sinking LPG and rising PNG safely.',
    category: EmergencyGuidelineCategory.leakResponse,
    isDo: true,
  ),
  EmergencyGuideline(
    id: 'dont-tape-repair',
    title: 'Do not tape or patch a leak yourself',
    reason: 'Temporary patches fail under gas pressure and delay safe repair.',
    category: EmergencyGuidelineCategory.leakResponse,
    isDo: false,
  ),
  EmergencyGuideline(
    id: 'do-leave-switches',
    title: 'Leave switches exactly as they are',
    reason: 'Avoiding switch movement prevents hidden sparks inside wall boxes.',
    category: EmergencyGuidelineCategory.electrical,
    isDo: true,
  ),
  EmergencyGuideline(
    id: 'dont-exhaust-fan',
    title: 'Do not turn on exhaust fans or lights',
    reason: 'Fan motors and relays generate sparks capable of triggering ignition.',
    category: EmergencyGuidelineCategory.electrical,
    isDo: false,
  ),
  EmergencyGuideline(
    id: 'do-evacuate-calmly',
    title: 'Walk everyone outside to fresh air',
    reason: 'Clearing the building protects people and pets from fire and inhalation risks.',
    category: EmergencyGuidelineCategory.evacuation,
    isDo: true,
  ),
  EmergencyGuideline(
    id: 'dont-call-indoors',
    title: 'Do not use phones inside the leak area',
    reason: 'Wait until you reach open air at a safe distance before dialing help.',
    category: EmergencyGuidelineCategory.evacuation,
    isDo: false,
  ),
  EmergencyGuideline(
    id: 'do-alert-neighbors',
    title: 'Warn nearby households verbally',
    reason: 'Knock firmly instead of ringing electric doorbells near a suspected leak.',
    category: EmergencyGuidelineCategory.evacuation,
    isDo: true,
  ),
  EmergencyGuideline(
    id: 'dont-use-lifts',
    title: 'Do not use elevators when evacuating',
    reason: 'Use stairwells so you are not trapped if power fails or sparks occur.',
    category: EmergencyGuidelineCategory.evacuation,
    isDo: false,
  ),
  EmergencyGuideline(
    id: 'do-pro-check',
    title: 'Wait for a certified gas technician',
    reason: 'Only trained personnel should pressure-test and clear damaged systems.',
    category: EmergencyGuidelineCategory.recovery,
    isDo: true,
  ),
  EmergencyGuideline(
    id: 'dont-reenter-early',
    title: 'Do not re-enter while any odor remains',
    reason: 'Gas pockets can linger near floors or cabinets even after brief airing.',
    category: EmergencyGuidelineCategory.recovery,
    isDo: false,
  ),
];
