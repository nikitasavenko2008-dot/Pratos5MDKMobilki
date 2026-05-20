import 'package:sqlite3/sqlite3.dart';

import '../../domain/models/user.dart';

class UserRepository {
  final Database _db;

  UserRepository(this._db);

  void insert(User user) {
    _db.execute(
      'INSERT OR REPLACE INTO users(id,name,phone,email,driverLicense) VALUES(?,?,?,?,?)',
      [user.id, user.name, user.phone, user.email, user.driverLicense],
    );
  }

  List<User> getAll() {
    final rows = _db.select('SELECT id,name,phone,email,driverLicense FROM users');
    return rows.map((r) => User.fromMap(r)).toList();
  }

  User? getById(String id) {
    final rows = _db.select(
      'SELECT id,name,phone,email,driverLicense FROM users WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? User.fromMap(rows.first) : null;
  }

  void delete(String id) {
    _db.execute('DELETE FROM users WHERE id=?', [id]);
  }
}
