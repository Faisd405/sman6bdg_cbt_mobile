import 'package:flutter/material.dart';
import 'package:sman6bdg_cbt_mobile/widgets/appbar_leading.dart';

class Login extends StatelessWidget {
  static const String routeName = '/login';

  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarLeading(),
        title: const Text('Login'),
      ),
      body: const Center(
        child: Text(
          'login',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
