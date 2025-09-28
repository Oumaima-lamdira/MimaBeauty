class StockMovement {
  final String type; // 'entrée' ou 'sortie'
  final String productName;
  final String description;
  final DateTime date;
  final String? userName;

  StockMovement({
    required this.type,
    required this.productName,
    required this.description,
    required this.date,
    this.userName,
  });

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'productName': productName,
      'description': description,
      'date': date.toIso8601String(),
      'userName': userName,
    };
  }

  factory StockMovement.fromMap(Map<String, dynamic> map) {
    return StockMovement(
      type: map['type'],
      productName: map['productName'],
      description: map['description'],
      date: DateTime.parse(map['date']),
      userName: map['userName'],
    );
  }
} 