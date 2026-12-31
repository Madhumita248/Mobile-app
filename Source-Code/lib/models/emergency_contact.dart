/// Category grouping contacts inside the emergency directory.
enum ContactCategory {
  emergencyService('Emergency Services'),
  gasProvider('Gas Providers'),
  personal('Personal & Local');

  const ContactCategory(this.label);

  final String label;
}

/// Directory entry for an emergency service, gas provider, or saved local contact.
class EmergencyContact {
  const EmergencyContact({
    required this.id,
    required this.name,
    required this.number,
    required this.description,
    required this.category,
    this.availability = '24x7',
    this.isVerified = false,
    this.isCustom = false,
  });

  final String id;
  final String name;
  final String number;
  final String description;
  final ContactCategory category;
  final String availability;
  final bool isVerified;
  final bool isCustom;

  bool matchesQuery(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    return name.toLowerCase().contains(normalized) ||
        number.toLowerCase().contains(normalized) ||
        description.toLowerCase().contains(normalized) ||
        category.label.toLowerCase().contains(normalized);
  }
}

/// Verified national emergency services and major LPG provider helplines (India).
///
/// Piped Natural Gas (PNG) customers should also save their local city gas
/// distributor emergency number using the "Add Contact" button.
const List<EmergencyContact> kVerifiedEmergencyContacts = [
  EmergencyContact(
    id: 'lpg-1906',
    name: 'All-India LPG Emergency Helpline',
    number: '1906',
    description:
        'Unified 24x7 gas leak & emergency line for Indane, HP Gas, and Bharatgas consumers.',
    category: ContactCategory.emergencyService,
    availability: '24x7 • Toll-Free',
    isVerified: true,
  ),
  EmergencyContact(
    id: 'national-112',
    name: 'National Emergency Response',
    number: '112',
    description: 'Single unified emergency dispatch for police, fire, and rescue.',
    category: ContactCategory.emergencyService,
    availability: '24x7',
    isVerified: true,
  ),
  EmergencyContact(
    id: 'fire-101',
    name: 'Fire & Rescue Service',
    number: '101',
    description: 'Immediate fire dispatch and hazardous gas leak containment.',
    category: ContactCategory.emergencyService,
    availability: '24x7',
    isVerified: true,
  ),
  EmergencyContact(
    id: 'ambulance-108',
    name: 'Ambulance / Medical Emergency',
    number: '108',
    description: 'Emergency medical aid for dizziness, burns, or inhalation distress.',
    category: ContactCategory.emergencyService,
    availability: '24x7',
    isVerified: true,
  ),
  EmergencyContact(
    id: 'police-100',
    name: 'Police Emergency',
    number: '100',
    description: 'Local police assistance and crowd/traffic clearance during incidents.',
    category: ContactCategory.emergencyService,
    availability: '24x7',
    isVerified: true,
  ),
  EmergencyContact(
    id: 'indane-care',
    name: 'Indane Gas (IndianOil) Helpline',
    number: '1800-2333-555',
    description: 'General customer care, complaints, and safety guidance. Use 1906 for active leaks.',
    category: ContactCategory.gasProvider,
    availability: 'Toll-Free',
    isVerified: true,
  ),
  EmergencyContact(
    id: 'hpgas-care',
    name: 'HP Gas (HPCL) Helpline',
    number: '1800-2333-555',
    description: 'General customer care, booking support, and distributor queries. Use 1906 for leaks.',
    category: ContactCategory.gasProvider,
    availability: 'Toll-Free',
    isVerified: true,
  ),
  EmergencyContact(
    id: 'bharatgas-care',
    name: 'Bharatgas (BPCL) SmartLine',
    number: '1800-22-4344',
    description: 'Customer support, complaints, and safety assistance. Use 1906 for active leaks.',
    category: ContactCategory.gasProvider,
    availability: 'Toll-Free',
    isVerified: true,
  ),
];
