import 'package:flutter/material.dart';
import 'package:online_shopping/app_database.dart';
import 'package:online_shopping/models/Product.dart' as model;
import '../models/alert.dart';
import '../models/stock_movement.dart';

class ProductProvider with ChangeNotifier {
  final AppDatabase _database;
  List<model.Product> _products = [];
  List<model.Product> _searchResults = [];
  List<StockMovement> _movements = [];

  ProductProvider(this._database) {
    _initializeDefaultProducts();
  }

  List<model.Product> get products => _products;
  List<model.Product> get searchResults => _searchResults;
  List<StockMovement> get movements => _movements;

  Future<void> _initializeDefaultProducts() async {
    final db = await _database.database;
    final List<Map<String, dynamic>> existingProducts =
        await db.query('products');

    if (existingProducts.isEmpty) {
      final defaultProducts = [
        model.Product(
          title: "Powder For Makeup And Two Brush Applicator",
          price: 2,
          size: 12,
          description:
              "High-quality makeup powder with two professional brush applicators",
          image: "assets/images/bag_1.png",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "Positive Light Silky Touch Highlighter",
          price: 5,
          size: 8,
          description: "Silky smooth highlighter for a radiant glow",
          image: "assets/images/bag_2.png",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "Liquid Foundation Makeup Beauty Splash",
          price: 6,
          size: 10,
          description: "Long-lasting liquid foundation for flawless coverage",
          image: "assets/images/bag_3.png",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "Rude Cosmetics Fairy Tale - 35 Eyeshadow Palette",
          price: 20,
          size: 11,
          description: "Classic makeup collection with timeless appeal",
          image: "assets/images/bag_4.png",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "Technic Concealer 3-IN-1 Canvas Honey correcteur",
          price: 9,
          size: 12,
          description: "Professional makeup set for the modern workplace",
          image: "assets/images/bag_5.png",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "Rouge à Lèvres Liquide - Couleur Intense & Fini Mat - Longue Tenue - Sans Transfert - À L'Acide Hyaluronique - Teinte : 245 French Kiss 5ml",
          price: 4,
          size: 12,
          description: "Elegant makeup collection for special occasions",
          image: "assets/images/bag_6.png",
          createdAt: DateTime.now().toIso8601String(),
        ),
         model.Product(
          title: "MocAllure Makeup book palette all in 1",
          price: 30,
          size: 20,
          description: "24  Eyeshadows / Fards à paupières + 6 Highlighters + 6 Blushers / Fards à joues + 6 Concealers / Correcteurs et Eyebrow powder / poudre à sourcils",
          image: "assets/images/1.jpg",
          createdAt: DateTime.now().toIso8601String(),
        ),
         model.Product(
          title: "Technic Blush Palette Warm Edit ",
          price: 7,
          size: 30,
          description: "Cruelty free and vegan.",
          image: "assets/images/2.jpg",
          createdAt: DateTime.now().toIso8601String(),
        ),
         model.Product(
          title: "Essence Palette Visage Love That Glow & Bronze ",
          price: 6,
          size: 30,
          description: "Face palette with highlighters and bronzers for a glowing, sun-kissed look",
          image: "assets/images/5.jpg",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "Mini Travel Portable Soft Makeup Brush Set 8pcs",
          price: 4,
          size: 20,
          description: "Mini set of 8 portable soft makeup brushes for travel: eyeshadow, foundation powder, lashes, lips, concealer, blush. 8 pieces.",
          image: "assets/images/3.jpg",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "10Pcs Makeup Brushes Set Foundation Highlighter",
          price: 5,
          size: 20,
          description: "Set of 10 makeup brushes for foundation, highlighter, and more. Perfect for professional and daily use.",
          image: "assets/images/4.png",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "Essence I Love Extreme Crazy Volume Mascara",
          price: 4,
          size: 12,
          description: "Mascara for extreme volume and bold lashes.",
          image: "assets/images/6.jpg",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "Kiss Beauty Lip Gloss, pack of 3 irresistible colors. Random colors.",
          price: 5,
          size: 10,
          description: "Set of 3 Kiss Beauty lip glosses in irresistible, random colors for a shiny finish.",
          image: "assets/images/7.jpg",
          createdAt: DateTime.now().toIso8601String(),
        ),
        model.Product(
          title: "Nyx Professional Makeup Lipgloss Fat Oil Lip Drip - Thats Chic, 4.8 ml",
          price: 6,
          size: 5,
          description: "Hydrating lip gloss with a shiny finish for a chic look.",
          image: "assets/images/8.jpg",
          createdAt: DateTime.now().toIso8601String(),
        ),
      ];

      for (var product in defaultProducts) {
        await db.insert('products', product.toMap());
      }
    }

    await loadProducts();
  }

  Future<void> loadProducts() async {
    final db = await _database.database;
    final List<Map<String, dynamic>> products = await db.query('products');
    _products =
        products.map((product) => model.Product.fromMap(product)).toList();
    notifyListeners();
  }

  Future<void> addProduct(model.Product product, {String? userName}) async {
    final db = await _database.database;
    await db.insert('products', product.toMap());
    await loadProducts();
    addMovement(StockMovement(
      type: 'entrée',
      productName: product.title,
      description: 'ajouté',
      date: DateTime.now(),
      userName: userName,
    ));
  }

  Future<void> updateProduct(model.Product product) async {
    final db = await _database.database;
    await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
    await loadProducts();
  }

  Future<void> deleteProduct(int id) async {
    final db = await _database.database;
    model.Product? product;
    try {
      product = _products.firstWhere((p) => p.id == id);
    } catch (e) {
      product = null;
    }
    await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
    await loadProducts();
    if (product != null) {
      addMovement(StockMovement(
        type: 'sortie',
        productName: product.title,
        description: 'retiré',
        date: DateTime.now(),
      ));
    }
  }

  Future<void> searchProducts(String query) async {
    final db = await _database.database;
    final List<Map<String, dynamic>> results = await db.query(
      'products',
      where: 'name LIKE ?',
      whereArgs: ['$query%'],
    );

    _searchResults =
        results.map((product) => model.Product.fromMap(product)).toList();
    notifyListeners();
  }

  List<AlertModel> get alerts {
    List<AlertModel> alerts = [];
    for (var product in _products) {
      // Stock faible (seuil = 5)
      if (product.size <= 5) {
        alerts.add(AlertModel(
          title: 'Low Stock',
          message: 'Only 2${product.size} items left for ${product.title}.',
          type: 'low_stock',
        ));
      }
      // Expiration proche (si champ expiryDate existe)
      // if (product.expiryDate != null) {
      //   final daysLeft = product.expiryDate.difference(DateTime.now()).inDays;
      //   if (daysLeft > 0 && daysLeft <= 7) {
      //     alerts.add(AlertModel(
      //       title: 'Expiring Soon',
      //       message: '${product.title} expires in $daysLeft days.',
      //       type: 'expiring_soon',
      //     ));
      //   }
      // }
    }
    return alerts;
  }

  void addMovement(StockMovement movement) {
    _movements.insert(0, movement);
    notifyListeners();
  }
}
