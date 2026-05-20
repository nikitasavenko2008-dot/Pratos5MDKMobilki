import 'package:sqlite3/sqlite3.dart';

import '../../domain/models/location.dart';

class LocationRepository {
  final Database _db;

  LocationRepository(this._db);

  void insert(Location location) {
    _db.execute(
      'INSERT OR REPLACE INTO locations(id,name,address) VALUES(?,?,?)',
      [location.id, location.name, location.address],
    );
  }

  List<Location> getAll() {
    final rows = _db.select('SELECT id,name,address FROM locations');
    return rows.map((r) => Location.fromMap(r)).toList();
  }

  Location? getById(String id) {
    final rows = _db.select(
      'SELECT id,name,address FROM locations WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Location.fromMap(rows.first) : null;
  }

  void delete(String id) {
    _db.execute('DELETE FROM locations WHERE id=?', [id]);
  }
}
