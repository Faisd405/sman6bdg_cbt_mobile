import 'package:flutter/material.dart';

class Profil extends StatelessWidget {
  static const String routeName = '/profil';

  const Profil({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Profil'),
      ),
    );
  }
}
