/// Basic profile information for the signed-in GasGuard user.
class UserProfile {
  const UserProfile({
    this.name = '',
    this.email = '',
    this.mobile = '',
    this.address = '',
    this.householdSize = 4,
    this.emergencyContact = '',
  });

  final String name;
  final String email;
  final String mobile;
  final String address;
  final int householdSize;
  final String emergencyContact;

  /// Up to two uppercase initials derived from [name], or `'GG'` when empty.
  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'GG';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  UserProfile copyWith({
    String? name,
    String? email,
    String? mobile,
    String? address,
    int? householdSize,
    String? emergencyContact,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      mobile: mobile ?? this.mobile,
      address: address ?? this.address,
      householdSize: householdSize ?? this.householdSize,
      emergencyContact: emergencyContact ?? this.emergencyContact,
    );
  }
}
