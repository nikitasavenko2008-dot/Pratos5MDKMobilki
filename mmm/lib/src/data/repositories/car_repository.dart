import 'package:sqlite3/sqlite3.dart';

import '../../domain/models/car.dart';

class CarRepository {
  final Database _db;

  CarRepository(this._db);

  void insert(Car car) {
    _db.execute(
      'INSERT OR REPLACE INTO cars(id,brand,model,licensePlate,pricePerDay,locationId) VALUES(?,?,?,?,?,?)',
      [car.id, car.brand, car.model, car.licensePlate, car.pricePerDay, car.locationId],
    );
  }

  List<Car> getAll() {
    final rows = _db.select(
      'SELECT id,brand,model,licensePlate,pricePerDay,locationId FROM cars',
    );
    return rows.map((r) => Car.fromMap(r)).toList();
  }

  Car? getById(String id) {
    final rows = _db.select(
      'SELECT id,brand,model,licensePlate,pricePerDay,locationId FROM cars WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Car.fromMap(rows.first) : null;
  }

  void delete(String id) {
    _db.execute('DELETE FROM cars WHERE id=?', [id]);
  }
}
