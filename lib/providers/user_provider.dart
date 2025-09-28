import 'package:flutter/material.dart';
import 'package:online_shopping/app_database.dart';
import 'package:online_shopping/models/user.dart' as model;

class UserProvider with ChangeNotifier {
  final AppDatabase _database;
  model.User? _currentUser;
  bool _isLoggedIn = false;

  UserProvider(this._database);

  model.User? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;

  Future<bool> checkLoginStatus() async {
    // Implement your login status check logic here
    // For example, check if there's a stored token or user session
    return _isLoggedIn;
  }

  Future<bool> login(String email, String password) async {
    final db = await _database.database;
    print('email: $email, password: $password');
    print(await db.query('users'));
    final List<Map<String, dynamic>> users = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );

    if (users.isNotEmpty) {
      _currentUser = model.User.fromMap(users.first);
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  Future<bool> register(String email, String password, String firstName, String lastName, {String role = 'user'}) async {
    print('email: $email, password: $password, firstName: $firstName, lastName: $lastName, role: $role');
    try {
      final db = await _database.database;
      await db.insert('users', {
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
        'createdAt': DateTime.now().toIso8601String(),
        'role': role,
      });
      return true;
    } catch (e) {
      return false;
    }
  }
} 