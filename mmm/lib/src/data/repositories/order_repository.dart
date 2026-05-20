import 'package:sqlite3/sqlite3.dart';

import '../../domain/models/order.dart';

class OrderRepository {
  final Database _db;

  OrderRepository(this._db);

  void insert(Order order) {
    _db.execute(
      'INSERT OR REPLACE INTO orders(id,rentalId,status,createdAt) VALUES(?,?,?,?)',
      [
        order.id,
        order.rentalId,
        order.status,
        order.createdAt.toIso8601String(),
      ],
    );
  }

  List<Order> getAll() {
    final rows = _db.select(
      'SELECT id,rentalId,status,createdAt FROM orders',
    );
    return rows.map((r) => Order.fromMap(r)).toList();
  }

  Order? getById(String id) {
    final rows = _db.select(
      'SELECT id,rentalId,status,createdAt FROM orders WHERE id=?',
      [id],
    );
    return rows.isNotEmpty ? Order.fromMap(rows.first) : null;
  }

  void delete(String id) {
    _db.execute('DELETE FROM orders WHERE id=?', [id]);
  }
}
