class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final String companyName;
  final String street;
  final String suite;
  final String city;
  final String zipcode;

  const User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.companyName,
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    final company = json['company'] as Map<String, dynamic>?;
    final address = json['address'] as Map<String, dynamic>?;

    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      website: json['website'] ?? '',
      companyName: company?['name'] ?? 'Sin empresa',
      street: address?['street'] ?? '',
      suite: address?['suite'] ?? '',
      city: address?['city'] ?? '',
      zipcode: address?['zipcode'] ?? '',
    );
  }

  String get initial => name.isNotEmpty ? name[0].toUpperCase() : '?';

  String get fullAddress {
    final parts = [street, suite, city, zipcode].where((e) => e.isNotEmpty);
    return parts.isEmpty ? 'No especificada' : parts.join(', ');
  }
}
