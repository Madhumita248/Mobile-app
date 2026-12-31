/// Visual category key used to pick icons for emergency action steps.
enum EmergencyStepIcon {
  flameOff,
  valveOff,
  ventilate,
  noSparks,
  evacuate,
  callHelp,
}

/// Ordered immediate action to follow during a suspected gas leak.
class EmergencyStep {
  const EmergencyStep({
    required this.order,
    required this.title,
    required this.shortAction,
    required this.detail,
    required this.icon,
  });

  final int order;
  final String title;
  final String shortAction;
  final String detail;
  final EmergencyStepIcon icon;
}

/// Reference emergency contact number displayed in the emergency guide.
class EmergencyHelpline {
  const EmergencyHelpline({
    required this.label,
    required this.number,
    required this.note,
  });

  final String label;
  final String number;
  final String note;
}

/// Six ordered immediate safety steps for a suspected gas leak.
const List<EmergencyStep> kEmergencySteps = [
  EmergencyStep(
    order: 1,
    title: 'Extinguish Open Flames',
    shortAction: 'Turn off stove burners immediately.',
    detail:
        'Put out candles, incense, or cooking flames safely if right beside you. Do not strike any match or lighter.',
    icon: EmergencyStepIcon.flameOff,
  ),
  EmergencyStep(
    order: 2,
    title: 'Shut Off the Gas Supply',
    shortAction: 'Close the regulator or main valve.',
    detail:
        'If safely reachable without lingering in strong fumes, turn the LPG regulator knob or PNG meter isolation valve fully OFF.',
    icon: EmergencyStepIcon.valveOff,
  ),
  EmergencyStep(
    order: 3,
    title: 'Ventilate Naturally',
    shortAction: 'Open doors and windows wide.',
    detail:
        'Allow fresh cross-breeze to disperse gas outdoors. Remember LPG pools low near floors while PNG rises toward ceilings.',
    icon: EmergencyStepIcon.ventilate,
  ),
  EmergencyStep(
    order: 4,
    title: 'Avoid All Sparks',
    shortAction: 'Leave electrical switches untouched.',
    detail:
        'Do not turn lights, exhaust fans, or switches ON or OFF, do not unplug appliances, and do not ring doorbells.',
    icon: EmergencyStepIcon.noSparks,
  ),
  EmergencyStep(
    order: 5,
    title: 'Evacuate Everyone',
    shortAction: 'Move calmly outside to fresh air.',
    detail:
        'Alert family members, neighbors, and pets. Walk to an open outdoor area away from the building and drains.',
    icon: EmergencyStepIcon.evacuate,
  ),
  EmergencyStep(
    order: 6,
    title: 'Call for Help Outside',
    shortAction: 'Dial emergency services from a safe distance.',
    detail:
        'Only use your phone once outdoors. Contact your gas emergency helpline or fire services and wait for clearance.',
    icon: EmergencyStepIcon.callHelp,
  ),
];

/// Critical actions to strictly avoid during a suspected gas leak.
const List<String> kEmergencyDonts = [
  'Never light a match, lighter, or flame to search for the leak.',
  'Never flip electric light switches, fans, or circuit breakers inside the room.',
  'Never use mobile phones or landline handsets inside a gas-filled space.',
  'Never try to seal or tape a leaking valve, pipe, or cracked hose yourself.',
  'Never re-enter the home until the area is ventilated and cleared by a technician.',
];

/// Standard emergency helpline numbers (verify local availability in your area).
const List<EmergencyHelpline> kEmergencyHelplines = [
  EmergencyHelpline(
    label: 'LPG Gas Leak Helpline',
    number: '1906',
    note: '24x7 national LPG emergency number (India)',
  ),
  EmergencyHelpline(
    label: 'National Emergency',
    number: '112',
    note: 'Unified police, fire & rescue emergency line',
  ),
  EmergencyHelpline(
    label: 'Fire Service',
    number: '101',
    note: 'Immediate fire & hazardous leak dispatch',
  ),
  EmergencyHelpline(
    label: 'Ambulance / Medical',
    number: '108',
    note: 'If anyone shows dizziness, nausea, or breathing distress',
  ),
];

/// Safe checks before resuming normal gas use after an incident.
const List<String> kRecoveryChecklist = [
  'Have a qualified gas technician inspect the cylinder, regulator, and hose.',
  'Confirm all lingering gas odor is completely gone before closing windows.',
  'Replace any damaged tubing, worn O-ring washer, or faulty regulator before relighting.',
  'Test burner ignition carefully while keeping a window open.',
];
