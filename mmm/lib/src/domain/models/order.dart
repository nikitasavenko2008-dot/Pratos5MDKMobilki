import 'identity.dart';

class Order implements Identity {
  @override
  final String id;
  final String rentalId;
  final String status;
  final DateTime createdAt;

  const Order({
    required this.id,
    required this.rentalId,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'rentalId': rentalId,
        'status': status,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'] as String,
      rentalId: map['rentalId'] as String,
      status: map['status'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  @override
  String toString() => 'Order $id: rental=$rentalId, status=$status, $createdAt';
}
