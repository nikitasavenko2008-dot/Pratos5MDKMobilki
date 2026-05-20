import 'dart:io';

import '../data/database.dart';
import '../data/repositories/car_repository.dart';
import '../data/repositories/location_repository.dart';
import '../data/repositories/order_repository.dart';
import '../data/repositories/rental_repository.dart';
import '../data/repositories/user_repository.dart';
import '../domain/models/car.dart';
import '../domain/models/location.dart';
import '../domain/models/order.dart';
import '../domain/models/rental.dart';
import '../domain/models/user.dart';
import 'input_helper.dart';

void runMenu(AppDatabase db) {
  final userRepo = UserRepository(db.sqlite);
  final locationRepo = LocationRepository(db.sqlite);
  final carRepo = CarRepository(db.sqlite);
  final rentalRepo = RentalRepository(db.sqlite);
  final orderRepo = OrderRepository(db.sqlite);

  while (true) {
    stdout.writeln('''
--- SavynArenda: Аренда автомобилей ---
1 — список пользователей
2 — добавить пользователя
3 — удалить пользователя по id
4 — список локаций
5 — добавить локацию
6 — удалить локацию по id
7 — список автомобилей
8 — добавить автомобиль
9 — удалить автомобиль по id
10 — список рент
11 — добавить ренту
12 — удалить ренту по id
13 — список заказов
14 — добавить заказ
15 — удалить заказ по id
16 — показать всё из базы
0 — выход
Выберите пункт:''');

    final choice = stdin.readLineSync()?.trim() ?? '';
    switch (choice) {
      case '1': _printUsers(userRepo); break;
      case '2': _addUser(userRepo); break;
      case '3': _deleteUser(userRepo); break;
      case '4': _printLocations(locationRepo); break;
      case '5': _addLocation(locationRepo); break;
      case '6': _deleteLocation(locationRepo); break;
      case '7': _printCars(carRepo); break;
      case '8': _addCar(carRepo, locationRepo); break;
      case '9': _deleteCar(carRepo); break;
      case '10': _printRentals(rentalRepo); break;
      case '11': _addRental(rentalRepo, userRepo, carRepo); break;
      case '12': _deleteRental(rentalRepo); break;
      case '13': _printOrders(orderRepo); break;
      case '14': _addOrder(orderRepo, rentalRepo); break;
      case '15': _deleteOrder(orderRepo); break;
      case '16': _printAllFromDb(userRepo, locationRepo, carRepo, rentalRepo, orderRepo); break;
      case '0': stdout.writeln('До свидания.'); return;
      default: stdout.writeln('Неизвестная команда.');
    }
    stdout.writeln();
  }
}

void _printUsers(UserRepository repo) {
  final list = repo.getAll();
  if (list.isEmpty) { stdout.writeln('Пользователей нет.'); return; }
  for (final u in list) stdout.writeln('id: ${u.id} | ${u.name} | ${u.phone} | ${u.email}');
}

void _printLocations(LocationRepository repo) {
  final list = repo.getAll();
  if (list.isEmpty) { stdout.writeln('Локаций нет.'); return; }
  for (final l in list) stdout.writeln('id: ${l.id} | ${l.name} | ${l.address}');
}

void _printCars(CarRepository repo) {
  final list = repo.getAll();
  if (list.isEmpty) { stdout.writeln('Автомобилей нет.'); return; }
  for (final c in list) stdout.writeln('id: ${c.id} | ${c.brand} ${c.model} | ${c.licensePlate} | ${c.pricePerDay} ₽/день | локация: ${c.locationId}');
}

void _printRentals(RentalRepository repo) {
  final list = repo.getAll();
  if (list.isEmpty) { stdout.writeln('Рент нет.'); return; }
  for (final r in list) stdout.writeln('id: ${r.id} | пользователь: ${r.userId} | авто: ${r.carId} | ${r.startDate.toLocal()} — ${r.endDate.toLocal()} | ${r.totalPrice} ₽');
}

void _printOrders(OrderRepository repo) {
  final list = repo.getAll();
  if (list.isEmpty) { stdout.writeln('Заказов нет.'); return; }
  for (final o in list) stdout.writeln('id: ${o.id} | рента: ${o.rentalId} | статус: ${o.status} | ${o.createdAt.toLocal()}');
}

void _printAllFromDb(UserRepository userRepo, LocationRepository locationRepo, CarRepository carRepo, RentalRepository rentalRepo, OrderRepository orderRepo) {
  stdout.writeln('=== Пользователи ==='); _printUsers(userRepo);
  stdout.writeln('=== Локации ==='); _printLocations(locationRepo);
  stdout.writeln('=== Автомобили ==='); _printCars(carRepo);
  stdout.writeln('=== Ренты ==='); _printRentals(rentalRepo);
  stdout.writeln('=== Заказы ==='); _printOrders(orderRepo);
}

void _addUser(UserRepository repo) {
  final id = askString('Введите id пользователя', fieldName: 'id');
  final name = askString('Введите имя', fieldName: 'Имя');
  final phone = askString('Введите телефон', fieldName: 'Телефон');
  final email = askString('Введите email', fieldName: 'Email');
  final driverLicense = askString('Введите номер водительских прав', fieldName: 'Водительские права');
  repo.insert(User(id: id, name: name, phone: phone, email: email, driverLicense: driverLicense));
  stdout.writeln('Пользователь сохранён.');
}

void _deleteUser(UserRepository repo) {
  final id = askString('Введите id пользователя для удаления', fieldName: 'id');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _addLocation(LocationRepository repo) {
  final id = askString('Введите id локации', fieldName: 'id');
  final name = askString('Введите название локации', fieldName: 'Название');
  final address = askString('Введите адрес', fieldName: 'Адрес');
  repo.insert(Location(id: id, name: name, address: address));
  stdout.writeln('Локация сохранена.');
}

void _deleteLocation(LocationRepository repo) {
  final id = askString('Введите id локации для удаления', fieldName: 'id');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _addCar(CarRepository repo, LocationRepository locationRepo) {
  stdout.writeln('Доступные локации:'); _printLocations(locationRepo);
  final id = askString('Введите id автомобиля', fieldName: 'id');
  final brand = askString('Введите марку', fieldName: 'Марка');
  final model = askString('Введите модель', fieldName: 'Модель');
  final licensePlate = askString('Введите номерной знак', fieldName: 'Номерной знак');
  final pricePerDay = askPositiveDouble('Введите цену за день', fieldName: 'Цена');
  final locationId = askString('Введите id локации', fieldName: 'id локации');
  repo.insert(Car(id: id, brand: brand, model: model, licensePlate: licensePlate, pricePerDay: pricePerDay, locationId: locationId));
  stdout.writeln('Автомобиль сохранён.');
}

void _deleteCar(CarRepository repo) {
  final id = askString('Введите id автомобиля для удаления', fieldName: 'id');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _addRental(RentalRepository repo, UserRepository userRepo, CarRepository carRepo) {
  stdout.writeln('Доступные пользователи:'); _printUsers(userRepo);
  stdout.writeln('Доступные автомобили:'); _printCars(carRepo);
  final id = askString('Введите id ренты', fieldName: 'id');
  final userId = askString('Введите id пользователя', fieldName: 'id пользователя');
  final carId = askString('Введите id автомобиля', fieldName: 'id автомобиля');
  final startDate = askDateTime('Введите дату начала', fieldName: 'Дата начала');
  final endDate = askDateTime('Введите дату окончания', fieldName: 'Дата окончания');
  final totalPrice = askPositiveDouble('Введите общую стоимость', fieldName: 'Стоимость');
  repo.insert(Rental(id: id, userId: userId, carId: carId, startDate: startDate, endDate: endDate, totalPrice: totalPrice));
  stdout.writeln('Рента сохранена.');
}

void _deleteRental(RentalRepository repo) {
  final id = askString('Введите id ренты для удаления', fieldName: 'id');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}

void _addOrder(OrderRepository repo, RentalRepository rentalRepo) {
  stdout.writeln('Доступные ренты:'); _printRentals(rentalRepo);
  final id = askString('Введите id заказа', fieldName: 'id');
  final rentalId = askString('Введите id ренты', fieldName: 'id ренты');
  final status = askString('Введите статус (created/confirmed/completed/cancelled)', fieldName: 'Статус');
  final createdAt = askDateTime('Введите дату создания заказа', fieldName: 'Дата создания');
  repo.insert(Order(id: id, rentalId: rentalId, status: status, createdAt: createdAt));
  stdout.writeln('Заказ сохранён.');
}

void _deleteOrder(OrderRepository repo) {
  final id = askString('Введите id заказа для удаления', fieldName: 'id');
  repo.delete(id);
  stdout.writeln('Готово (если id был в базе).');
}
