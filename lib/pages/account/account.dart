import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 244, 54, 190),
        title: Text('Account'),
      ),
      body: Center(
        child: Text('Account'),
      ),
    );
  }
}
