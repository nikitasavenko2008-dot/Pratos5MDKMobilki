import 'package:sqlite3/sqlite3.dart';

import '../../domain/models/rental.dart';

class RentalRepository {
  final Database _db;

  RentalRepository(this._db);

  void insert(Rental rental) {
    _db.execute(
      'INSERT OR REPLACE INTO rentals(id,userId,carId,startDate,endDate,totalPrice) VALUES(?,?,?,?,?,?)',
      [
        rental.id,
        rental.userId,
        rental.carId,
        rental.startDate.toIso8601String(),
        rental.endDate.toIso8601String(),
        rental.totalPrice,
      ],
    );
  }

  List<Rental> getAll() {
    final rows = _db.select(
      'SELECT id,userId,carId,startDate,endDate,totalPrice FROM rentals',
    );
    return rows.map((r) => Rental.fromMap(r)).toList();
  }

  Rental? getById(String id) {
    final rows = _db.select(
      'SELECT id,userId,carId,startDate,endDate,totalPrice FROM rentals WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Rental.fromMap(rows.first) : null;
  }

  void delete(String id) {
    _db.execute('DELETE FROM rentals WHERE id=?', [id]);
  }
}
