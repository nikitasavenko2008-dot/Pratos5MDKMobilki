import 'identity.dart';

class Location implements Identity {
  @override
  final String id;
  final String name;
  final String address;

  const Location({
    required this.id,
    required this.name,
    required this.address,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'address': address,
      };

  factory Location.fromMap(Map<String, dynamic> map) {
    return Location(
      id: map['id'] as String,
      name: map['name'] as String,
      address: map['address'] as String,
    );
  }

  @override
  String toString() => '$name — $address';
}
