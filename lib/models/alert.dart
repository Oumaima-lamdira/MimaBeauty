class AlertModel {
  final String title;
  final String message;
  final String type; // 'low_stock' ou 'expiring_soon'
 
  AlertModel({required this.title, required this.message, required this.type});
} 