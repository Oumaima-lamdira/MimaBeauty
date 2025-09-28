import 'package:flutter/material.dart';
import 'package:online_shopping/app_database.dart';
import 'package:online_shopping/models/Product.dart';
import 'package:online_shopping/models/user.dart' as model;

class FavoritesProvider with ChangeNotifier {
  final AppDatabase _database;
  final Map<int, List<int>> _favorites = {}; // userId -> List of productIds

  FavoritesProvider(this._database) {
    _initFavorites();
  }

  Future<void> _initFavorites() async {
    final db = await _database.database;
    
    // Check if favorites table exists
    final tables = await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE type='table' AND name='favorites'"
    );
    
    if (tables.isEmpty) {
      // Create favorites table if it doesn't exist
      await db.execute('''
        CREATE TABLE favorites (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          userId INTEGER NOT NULL,
          productId INTEGER NOT NULL,
          FOREIGN KEY (userId) REFERENCES users (id),
          FOREIGN KEY (productId) REFERENCES products (id)
        )
      ''');
    }
    
    // Load favorites from database
    final favoritesList = await db.query('favorites');
    for (final favorite in favoritesList) {
      final userId = favorite['userId'] as int;
      final productId = favorite['productId'] as int;
      
      if (!_favorites.containsKey(userId)) {
        _favorites[userId] = [];
      }
      
      _favorites[userId]!.add(productId);
    }
    
    notifyListeners();
  }

  bool isFavorite(int? userId, int? productId) {
    if (userId == null || productId == null) return false;
    return _favorites[userId]?.contains(productId) ?? false;
  }

  Future<void> toggleFavorite(model.User? user, Product product) async {
    if (user == null || product.id == null) return;
    
    final userId = user.id;
    final productId = product.id;
    
    if (userId == null) return;
    
    if (!_favorites.containsKey(userId)) {
      _favorites[userId] = [];
    }
    
    final isFav = _favorites[userId]!.contains(productId);
    final db = await _database.database;
    
    if (isFav) {
      // Remove from favorites
      _favorites[userId]!.remove(productId);
      await db.delete(
        'favorites',
        where: 'userId = ? AND productId = ?',
        whereArgs: [userId, productId],
      );
    } else {
      // Add to favorites
      _favorites[userId]!.add(productId!);
      await db.insert('favorites', {
        'userId': userId,
        'productId': productId,
      });
    }
    
    notifyListeners();
  }

  List<int> getUserFavorites(int? userId) {
    if (userId == null) return [];
    return _favorites[userId] ?? [];
  }
}