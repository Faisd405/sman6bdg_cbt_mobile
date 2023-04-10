import 'package:flutter/material.dart';
import 'package:sman6bdg_cbt_mobile/screens/landing_page.dart';
import 'package:sman6bdg_cbt_mobile/screens/login_screen.dart';
import 'package:sman6bdg_cbt_mobile/themes/light_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SMAN 6 BANDUNG CBT APPLICATION',
      theme: lightTheme,
      home: const LandingPage(),
      routes: {
        LandingPage.routeName: (context) => const LandingPage(),
        LoginScreen.routeName: (context) => const LoginScreen(),
      },
    );
  }
}
