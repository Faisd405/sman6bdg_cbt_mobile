import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth.dart';

class Evaluasi extends StatelessWidget {
  static const String routeName = '/evaluasi';

  const Evaluasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () =>
              Provider.of<Auth>(context, listen: false).logout(context),
          child: const Text('Logout'),
        ),
      ),
    );
  }
}
