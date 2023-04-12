import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../navigations/bottom_nav.dart';
import '../providers/auth.dart';
import 'landing_page.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash-screen';

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Auth? _auth;

  @override
  void initState() {
    super.initState();
    Future.delayed(
      const Duration(seconds: 2),
      () async {
        _auth = Provider.of<Auth>(context, listen: false);

        await _auth!.tryAutoLogin();

        if (context.mounted) {
          if (_auth!.isAuth) {
            Navigator.of(context).pushReplacementNamed(BottomNav.routeName);
          } else {
            Navigator.of(context).pushReplacementNamed(LandingPage.routeName);
          }
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/images/logo.png',
          width: 200,
          height: 200,
        ),
      ),
    );
  }
}
