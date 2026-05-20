import 'identity.dart';

class Car implements Identity {
  @override
  final String id;
  final String brand;
  final String model;
  final String licensePlate;
  final double pricePerDay;
  final String locationId;

  const Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.licensePlate,
    required this.pricePerDay,
    required this.locationId,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'brand': brand,
        'model': model,
        'licensePlate': licensePlate,
        'pricePerDay': pricePerDay,
        'locationId': locationId,
      };

  factory Car.fromMap(Map<String, dynamic> map) {
    return Car(
      id: map['id'] as String,
      brand: map['brand'] as String,
      model: map['model'] as String,
      licensePlate: map['licensePlate'] as String,
      pricePerDay: _asDouble(map['pricePerDay']),
      locationId: map['locationId'] as String,
    );
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    throw FormatException('Ожидали число', value);
  }

  @override
  String toString() => '$brand $model ($licensePlate) — $pricePerDay ₽/день';
}
