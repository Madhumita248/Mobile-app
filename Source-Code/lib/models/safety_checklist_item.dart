/// Household zone covered by the interactive gas safety audit checklist.
enum ChecklistRoom {
  kitchen('Kitchen'),
  cylinderArea('Cylinder Area'),
  ventilation('Ventilation'),
  emergency('Emergency');

  const ChecklistRoom(this.label);

  final String label;
}

/// Single inspectable item inside the household gas safety checklist.
class SafetyChecklistItem {
  const SafetyChecklistItem({
    required this.id,
    required this.title,
    required this.detail,
    required this.room,
    this.isCustom = false,
  });

  final String id;
  final String title;
  final String detail;
  final ChecklistRoom room;
  final bool isCustom;
}

/// Default 12-point household gas safety inspection checklist.
const List<SafetyChecklistItem> kDefaultHouseholdChecklist = [
  SafetyChecklistItem(
    id: 'k-blue-flame',
    title: 'All burners show a steady blue flame',
    detail: 'No persistent yellow/orange flickering or black soot on pans.',
    room: ChecklistRoom.kitchen,
  ),
  SafetyChecklistItem(
    id: 'k-knobs-off',
    title: 'Burner knobs turn smoothly and shut tightly',
    detail: 'Confirm each knob snaps cleanly back to OFF with no sticking.',
    room: ChecklistRoom.kitchen,
  ),
  SafetyChecklistItem(
    id: 'k-clear-flammables',
    title: 'Cooking zone clear of flammable items',
    detail: 'Towels, sprays, plastics, and curtains kept well back from flames.',
    room: ChecklistRoom.kitchen,
  ),
  SafetyChecklistItem(
    id: 'c-upright',
    title: 'Active & spare cylinders stand upright',
    detail: 'Placed on a flat, dry floor with safety caps fitted on spares.',
    room: ChecklistRoom.cylinderArea,
  ),
  SafetyChecklistItem(
    id: 'c-hose-valid',
    title: 'Gas hose free of cracks and within expiry',
    detail: 'Certified tubing checked end-to-end with snug metal clamps.',
    room: ChecklistRoom.cylinderArea,
  ),
  SafetyChecklistItem(
    id: 'c-regulator-lock',
    title: 'Regulator locked firmly with no odor',
    detail: 'Passed soapy-water check around collar and valve washer.',
    room: ChecklistRoom.cylinderArea,
  ),
  SafetyChecklistItem(
    id: 'v-window-open',
    title: 'Cross-ventilation window opens easily',
    detail: 'Unobstructed window or exhaust grille ready during cooking.',
    room: ChecklistRoom.ventilation,
  ),
  SafetyChecklistItem(
    id: 'v-floor-vents',
    title: 'Lower floor-level air vents unobstructed',
    detail: 'Important for dispersing heavier-than-air LPG near the floor.',
    room: ChecklistRoom.ventilation,
  ),
  SafetyChecklistItem(
    id: 'v-hood-clean',
    title: 'Exhaust grille / chimney free of heavy grease',
    detail: 'Clear vents allow steady airflow out of the kitchen.',
    room: ChecklistRoom.ventilation,
  ),
  SafetyChecklistItem(
    id: 'e-numbers-visible',
    title: 'Emergency numbers posted or on speed dial',
    detail: '1906, 112, fire service, and family contact easy to find.',
    room: ChecklistRoom.emergency,
  ),
  SafetyChecklistItem(
    id: 'e-valve-access',
    title: 'Main shut-off valve easy to reach',
    detail: 'Not blocked by storage boxes, bins, or heavy cookware.',
    room: ChecklistRoom.emergency,
  ),
  SafetyChecklistItem(
    id: 'e-family-briefed',
    title: 'Everyone knows the leak evacuation plan',
    detail: 'Shut gas, open windows, no switches, exit calmly, call outside.',
    room: ChecklistRoom.emergency,
  ),
];
