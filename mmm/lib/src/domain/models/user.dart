import 'identity.dart';

class User implements Identity {
  @override
  final String id;
  final String name;
  final String phone;
  final String email;
  final String driverLicense;

  const User({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.driverLicense,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'phone': phone,
        'email': email,
        'driverLicense': driverLicense,
      };

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] as String,
      name: map['name'] as String,
      phone: map['phone'] as String,
      email: map['email'] as String,
      driverLicense: map['driverLicense'] as String,
    );
  }

  @override
  String toString() => '$name | $phone | $email';
}
