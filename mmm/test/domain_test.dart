import 'package:savyn_arenda/savyn_arenda.dart';
import 'package:test/test.dart';

void main() {
  group('User model', () {
    test('toMap / fromMap roundtrip', () {
      final user = User(
        id: 'u1',
        name: 'Иван',
        phone: '+79001234567',
        email: 'ivan@test.com',
        driverLicense: '77 AA 123456',
      );
      final map = user.toMap();
      final restored = User.fromMap(map);
      expect(restored.id, equals(user.id));
      expect(restored.name, equals(user.name));
      expect(restored.phone, equals(user.phone));
      expect(restored.email, equals(user.email));
      expect(restored.driverLicense, equals(user.driverLicense));
    });
  });

  group('Location model', () {
    test('toMap / fromMap roundtrip', () {
      final loc = Location(id: 'l1', name: 'Центр', address: 'ул. Ленина, 1');
      final restored = Location.fromMap(loc.toMap());
      expect(restored.id, equals(loc.id));
      expect(restored.name, equals(loc.name));
      expect(restored.address, equals(loc.address));
    });
  });

  group('Car model', () {
    test('toMap / fromMap roundtrip', () {
      final car = Car(
        id: 'c1',
        brand: 'Toyota',
        model: 'Camry',
        licensePlate: 'А123БВ777',
        pricePerDay: 3500.0,
        locationId: 'l1',
      );
      final restored = Car.fromMap(car.toMap());
      expect(restored.id, equals(car.id));
      expect(restored.brand, equals(car.brand));
      expect(restored.pricePerDay, equals(car.pricePerDay));
      expect(restored.locationId, equals(car.locationId));
    });
  });

  group('Rental model', () {
    test('toMap / fromMap roundtrip', () {
      final rental = Rental(
        id: 'r1',
        userId: 'u1',
        carId: 'c1',
        startDate: DateTime.parse('2025-06-01T10:00:00'),
        endDate: DateTime.parse('2025-06-05T10:00:00'),
        totalPrice: 14000.0,
      );
      final restored = Rental.fromMap(rental.toMap());
      expect(restored.id, equals(rental.id));
      expect(restored.startDate, equals(rental.startDate));
      expect(restored.totalPrice, equals(rental.totalPrice));
    });
  });

  group('Order model', () {
    test('toMap / fromMap roundtrip', () {
      final order = Order(
        id: 'o1',
        rentalId: 'r1',
        status: 'confirmed',
        createdAt: DateTime.parse('2025-05-20T08:00:00'),
      );
      final restored = Order.fromMap(order.toMap());
      expect(restored.id, equals(order.id));
      expect(restored.status, equals(order.status));
      expect(restored.createdAt, equals(order.createdAt));
    });
  });
}
