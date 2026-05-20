import 'identity.dart';

class Rental implements Identity {
  @override
  final String id;
  final String userId;
  final String carId;
  final DateTime startDate;
  final DateTime endDate;
  final double totalPrice;

  const Rental({
    required this.id,
    required this.userId,
    required this.carId,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'userId': userId,
        'carId': carId,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'totalPrice': totalPrice,
      };

  factory Rental.fromMap(Map<String, dynamic> map) {
    return Rental(
      id: map['id'] as String,
      userId: map['userId'] as String,
      carId: map['carId'] as String,
      startDate: DateTime.parse(map['startDate'] as String),
      endDate: DateTime.parse(map['endDate'] as String),
      totalPrice: (map['totalPrice'] as num).toDouble(),
    );
  }

  @override
  String toString() =>
      'Rental $id: user=$userId, car=$carId, ${startDate.toLocal()} — ${endDate.toLocal()}, $totalPrice ₽';
}
