import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

class AppDatabase {
  final Database _db;

  AppDatabase._(this._db) {
    _createTables();
  }

  factory AppDatabase.open(String filePath) {
    return AppDatabase._(sqlite3.open(filePath));
  }

  factory AppDatabase.inApp() {
    final filePath = p.join(Directory.current.path, 'savyn_arenda.db');
    return AppDatabase.open(filePath);
  }

  Database get sqlite => _db;

  void _createTables() {
    _db.execute('''
      CREATE TABLE IF NOT EXISTS users (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        phone TEXT NOT NULL,
        email TEXT NOT NULL,
        driverLicense TEXT NOT NULL
      );
    ''');

    _db.execute('''
      CREATE TABLE IF NOT EXISTS locations (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        address TEXT NOT NULL
      );
    ''');

    _db.execute('''
      CREATE TABLE IF NOT EXISTS cars (
        id TEXT PRIMARY KEY,
        brand TEXT NOT NULL,
        model TEXT NOT NULL,
        licensePlate TEXT NOT NULL,
        pricePerDay REAL NOT NULL,
        locationId TEXT NOT NULL,
        FOREIGN KEY (locationId) REFERENCES locations(id) ON DELETE CASCADE
      );
    ''');

    _db.execute('''
      CREATE TABLE IF NOT EXISTS rentals (
        id TEXT PRIMARY KEY,
        userId TEXT NOT NULL,
        carId TEXT NOT NULL,
        startDate TEXT NOT NULL,
        endDate TEXT NOT NULL,
        totalPrice REAL NOT NULL,
        FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE,
        FOREIGN KEY (carId) REFERENCES cars(id) ON DELETE CASCADE
      );
    ''');

    _db.execute('''
      CREATE TABLE IF NOT EXISTS orders (
        id TEXT PRIMARY KEY,
        rentalId TEXT NOT NULL,
        status TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        FOREIGN KEY (rentalId) REFERENCES rentals(id) ON DELETE CASCADE
      );
    ''');
  }

  void close() {
    _db.dispose();
  }
}
