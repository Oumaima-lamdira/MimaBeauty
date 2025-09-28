import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';

class AlertsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final alerts = Provider.of<ProductProvider>(context).alerts;

    return Scaffold(
      appBar: AppBar(
        title: Text('Alerts'),
        backgroundColor: const Color.fromARGB(255, 244, 54, 190),
      ),
      body: ListView.builder(
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(Icons.warning, color: Colors.orange, size: 32),
              title: Text(alert.title, style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(alert.message),
            ),
          );
        },
      ),
    );
  }
} 