import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:savyn_arenda/savyn_arenda.dart';
import 'package:test/test.dart';

void main() {
  late AppDatabase db;
  late UserRepository userRepo;
  late LocationRepository locationRepo;
  late CarRepository carRepo;
  late RentalRepository rentalRepo;
  late OrderRepository orderRepo;

  setUp(() {
    final tempPath = p.join(Directory.systemTemp.path, 'savyn_test_${DateTime.now().millisecondsSinceEpoch}.db');
    db = AppDatabase.open(tempPath);
    userRepo = UserRepository(db.sqlite);
    locationRepo = LocationRepository(db.sqlite);
    carRepo = CarRepository(db.sqlite);
    rentalRepo = RentalRepository(db.sqlite);
    orderRepo = OrderRepository(db.sqlite);
  });

  tearDown(() {
    db.close();
  });

  group('UserRepository', () {
    test('insert and getAll', () {
      final user = User(id: 'u1', name: 'Анна', phone: '+7999', email: 'a@b.ru', driverLicense: '11 22 333333');
      userRepo.insert(user);
      final all = userRepo.getAll();
      expect(all.length, equals(1));
      expect(all.first.name, equals('Анна'));
    });

    test('getById returns correct user', () {
      userRepo.insert(User(id: 'u2', name: 'Петр', phone: '+7888', email: 'p@b.ru', driverLicense: '22 33 444444'));
      final found = userRepo.getById('u2');
      expect(found, isNotNull);
      expect(found!.name, equals('Петр'));
    });

    test('delete removes user', () {
      userRepo.insert(User(id: 'u3', name: 'Мария', phone: '+7777', email: 'm@b.ru', driverLicense: '33 44 555555'));
      userRepo.delete('u3');
      expect(userRepo.getById('u3'), isNull);
    });
  });

  group('LocationRepository', () {
    test('insert and getAll', () {
      locationRepo.insert(Location(id: 'l1', name: 'Аэропорт', address: 'ул. Авиационная'));
      expect(locationRepo.getAll().length, equals(1));
    });
  });

  group('CarRepository', () {
    test('insert and read with FK', () {
      locationRepo.insert(Location(id: 'l1', name: 'Центр', address: 'ул. Центральная'));
      carRepo.insert(Car(id: 'c1', brand: 'Kia', model: 'Rio', licensePlate: 'А111АА77', pricePerDay: 2000, locationId: 'l1'));
      final car = carRepo.getById('c1');
      expect(car, isNotNull);
      expect(car!.brand, equals('Kia'));
    });
  });

  group('RentalRepository', () {
    test('insert and read', () {
      userRepo.insert(User(id: 'u1', name: 'Иван', phone: '+7111', email: 'i@b.ru', driverLicense: '12 34 567890'));
      locationRepo.insert(Location(id: 'l1', name: 'Центр', address: 'ул. Главная'));
      carRepo.insert(Car(id: 'c1', brand: 'BMW', model: 'X5', licensePlate: 'В222ВВ77', pricePerDay: 5000, locationId: 'l1'));

      rentalRepo.insert(Rental(
        id: 'r1',
        userId: 'u1',
        carId: 'c1',
        startDate: DateTime.parse('2025-07-01T09:00:00'),
        endDate: DateTime.parse('2025-07-03T09:00:00'),
        totalPrice: 10000,
      ));

      final rental = rentalRepo.getById('r1');
      expect(rental, isNotNull);
      expect(rental!.totalPrice, equals(10000));
    });
  });

  group('OrderRepository', () {
    test('insert and read', () {
      userRepo.insert(User(id: 'u1', name: 'Иван', phone: '+7111', email: 'i@b.ru', driverLicense: '12 34 567890'));
      locationRepo.insert(Location(id: 'l1', name: 'Центр', address: 'ул. Главная'));
      carRepo.insert(Car(id: 'c1', brand: 'BMW', model: 'X5', licensePlate: 'В222ВВ77', pricePerDay: 5000, locationId: 'l1'));
      rentalRepo.insert(Rental(
        id: 'r1',
        userId: 'u1',
        carId: 'c1',
        startDate: DateTime.parse('2025-07-01T09:00:00'),
        endDate: DateTime.parse('2025-07-03T09:00:00'),
        totalPrice: 10000,
      ));

      orderRepo.insert(Order(
        id: 'o1',
        rentalId: 'r1',
        status: 'confirmed',
        createdAt: DateTime.parse('2025-06-25T12:00:00'),
      ));

      final order = orderRepo.getById('o1');
      expect(order, isNotNull);
      expect(order!.status, equals('confirmed'));
    });
  });
}
