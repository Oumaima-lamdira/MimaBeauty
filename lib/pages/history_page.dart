import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';

class HistoryPage extends StatelessWidget {
  String timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inHours < 24) return 'il y a ${diff.inHours} h';
    return 'il y a ${diff.inDays} jour${diff.inDays > 1 ? 's' : ''}';
  }

  @override
  Widget build(BuildContext context) {
    final movements = Provider.of<ProductProvider>(context).movements;

    return Scaffold(
      appBar: AppBar(
        title: Text('Historique'),
        backgroundColor: const Color.fromARGB(255, 244, 54, 190),
      ),
      body: ListView.builder(
        itemCount: movements.length,
        itemBuilder: (context, index) {
          final m = movements[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(
                m.type == 'entrée' ? Icons.arrow_upward : Icons.arrow_downward,
                color: m.type == 'entrée' ? Colors.green : Colors.red,
                size: 32,
              ),
              title: Text(
                m.type == 'entrée' ? 'Entrée' : 'Sortie',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: m.type == 'entrée' ? Colors.green : Colors.red,
                ),
              ),
              subtitle: Text('${m.productName} ${m.description}${m.userName != null && m.userName!.trim().isNotEmpty ? '\nPar: ${m.userName}' : ''}'),
              trailing: Text(timeAgo(m.date)),
            ),
          );
        },
      ),
    );
  }
}