import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

class AppDatabase {
  static final AppDatabase instance = AppDatabase._init();
  static Database? _database;

  AppDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    if (kIsWeb) {
      // For web platform
      databaseFactory = databaseFactoryFfiWeb;
      return await databaseFactory.openDatabase(
        'shop.db',
        options: OpenDatabaseOptions(
          version: 1,
          onCreate: _createDB,
        ),
      );
    } else {
      // For mobile and desktop platforms
      final dbPath = await getApplicationDocumentsDirectory();
      final path = join(dbPath.path, 'shop.db');
      return await openDatabase(
        path,
        version: 1,
        onCreate: _createDB,
      );
    }
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        price REAL NOT NULL,
        quantity INTEGER NOT NULL,
        imageUrl TEXT,
        createdAt TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        firstName TEXT NOT NULL,
        lastName TEXT NOT NULL,
        email TEXT NOT NULL,
        password TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        role TEXT NOT NULL DEFAULT 'user'
      )
    ''');

    await db.execute('''
      CREATE TABLE stock_movements (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT NOT NULL,
        productName TEXT NOT NULL,
        description TEXT,
        date TEXT NOT NULL,
        userName TEXT
      )
    ''');

    // Création d'un utilisateur admin par défaut si la table users est vide
    final List<Map<String, dynamic>> users = await db.query('users');
    if (users.isEmpty) {
      await db.insert('users', {
        'firstName': 'Admin',
        'lastName': 'Admin',
        'email': 'admin@mimabeauty.com',
        'password': 'admin123', // À sécuriser en prod !
        'createdAt': DateTime.now().toIso8601String(),
        'role': 'admin',
      });
    }
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
