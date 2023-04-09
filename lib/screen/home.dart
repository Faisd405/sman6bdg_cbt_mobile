import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SMAN 6 BANDUNG CBT APPLICATION'),
      ),
      body: const Center(
        child: Text(
          'rezaa was here 😊',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
