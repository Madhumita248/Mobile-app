/// Relative density of a gas compared to surrounding air.
enum GasDensity {
  heavierThanAir('Heavier than air', 'Settles low near floors and drains'),
  lighterThanAir('Lighter than air', 'Rises upward toward ceilings and vents'),
  similarToAir('Similar to air', 'Mixes evenly throughout enclosed spaces');

  const GasDensity(this.label, this.behavior);

  final String label;
  final String behavior;
}

/// Educational reference entry describing a commonly used or hazardous gas.
class GasTypeInfo {
  const GasTypeInfo({
    required this.id,
    required this.code,
    required this.name,
    required this.composition,
    required this.density,
    required this.odor,
    required this.commonUses,
    required this.storageMethod,
    required this.safetyNotes,
    required this.emergencyAction,
    this.isHazardOnly = false,
  });

  final String id;
  final String code;
  final String name;
  final String composition;
  final GasDensity density;
  final String odor;
  final String commonUses;
  final String storageMethod;
  final List<String> safetyNotes;
  final String emergencyAction;

  /// True for unintended toxic byproducts like Carbon Monoxide rather than fuel gases.
  final bool isHazardOnly;
}

/// Reference catalog covering LPG, PNG, CNG, Biogas, and Carbon Monoxide.
const List<GasTypeInfo> kGasTypeGuides = [
  GasTypeInfo(
    id: 'lpg',
    code: 'LPG',
    name: 'Liquefied Petroleum Gas',
    composition: 'Mostly Propane (C3H8) and Butane (C4H10)',
    density: GasDensity.heavierThanAir,
    odor: 'Odorless naturally; ethyl mercaptan added (rotten-egg smell)',
    commonUses: 'Home cooking, commercial kitchens, water heaters, catering',
    storageMethod: 'Pressurized steel cylinders (5 kg to 47.5 kg) or bulk tanks',
    safetyNotes: [
      'Because LPG is heavier than air, leaks pool along floors and inside low cabinets.',
      'Keep cylinders upright in well-ventilated spaces with lower floor vents clear.',
      'Inspect the rubber washer, hose expiry date, and regulator lock regularly.',
    ],
    emergencyAction:
        'Turn off the regulator knob, open low doors and windows, avoid all switches and sparks, and exit immediately.',
  ),
  GasTypeInfo(
    id: 'png',
    code: 'PNG',
    name: 'Piped Natural Gas',
    composition: 'Primarily Methane (CH4)',
    density: GasDensity.lighterThanAir,
    odor: 'Odorless naturally; sulfur-based odorant added for leak detection',
    commonUses: 'Continuous piped domestic cooking, geysers, commercial heating',
    storageMethod: 'Delivered directly through metered underground pipelines',
    safetyNotes: [
      'Since PNG is lighter than air, leaked gas rises and escapes faster through upper vents.',
      'Always know where the main isolation valve and meter shut-off valve are located.',
      'Never hang clothes, wires, or heavy items on domestic gas pipelines.',
    ],
    emergencyAction:
        'Close the appliance and meter isolation valves, open upper windows, avoid electrical switches, and call your PNG emergency line.',
  ),
  GasTypeInfo(
    id: 'cng',
    code: 'CNG',
    name: 'Compressed Natural Gas',
    composition: 'Compressed Methane (CH4) at high pressure (200–250 bar)',
    density: GasDensity.lighterThanAir,
    odor: 'Light mercaptan odorant added for safety detection',
    commonUses: 'Vehicles, fleet transport, backup industrial fuel',
    storageMethod: 'Thick-walled high-pressure seamless steel or composite cylinders',
    safetyNotes: [
      'High-pressure storage demands certified tanks and scheduled hydro-testing.',
      'Always turn off the vehicle ignition and exit the cabin while refueling.',
      'Listen for hissing and check valves after any cylinder maintenance.',
    ],
    emergencyAction:
        'Move away from the vehicle or cylinder, avoid ignition sources, keep the area open-air, and alert station staff or emergency services.',
  ),
  GasTypeInfo(
    id: 'biogas',
    code: 'Biogas',
    name: 'Renewable Biogas',
    composition: 'Methane (50–70%), Carbon Dioxide (30–45%), trace gases',
    density: GasDensity.lighterThanAir,
    odor: 'Mild earthy or slight sulfurous odor depending on filtration',
    commonUses: 'Rural cooking, farm heating, decentralized power generation',
    storageMethod: 'Low-pressure anaerobic digesters, domes, or gas balloons',
    safetyNotes: [
      'Maintain moisture traps and pipeline seals to prevent leakage and backflow.',
      'Ensure flame arrestors are installed on digester-to-stove lines.',
      'Keep digester pits vented safely away from living areas and open flames.',
    ],
    emergencyAction:
        'Shut the digester outlet valve, ventilate the cooking area well, extinguish nearby flames, and inspect pipes before relighting.',
  ),
  GasTypeInfo(
    id: 'co',
    code: 'CO',
    name: 'Carbon Monoxide (Hazard)',
    composition: 'One carbon atom + one oxygen atom (incomplete combustion)',
    density: GasDensity.similarToAir,
    odor: 'Completely colorless, tasteless, and odorless — undetectable by smell',
    commonUses: 'Not a fuel; dangerous byproduct of poorly vented gas burning',
    storageMethod: 'Forms when LPG, PNG, or other fuels burn without enough oxygen',
    isHazardOnly: true,
    safetyNotes: [
      'Watch for yellow/orange burner flames and soot buildup — both signal incomplete combustion.',
      'Early warning symptoms include headache, dizziness, nausea, and confusion.',
      'Never operate unvented gas heaters or kitchen stoves inside sealed rooms.',
    ],
    emergencyAction:
        'Turn off the appliance, open doors and windows, move everyone into fresh air immediately, and seek medical help if symptoms occur.',
  ),
];
