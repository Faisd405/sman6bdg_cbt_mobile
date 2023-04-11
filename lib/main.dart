import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'screens/home.dart';
import 'screens/splash_screen.dart';

import 'providers/auth.dart';
import 'screens/landing_page.dart';
import 'screens/login_screen.dart';
import 'themes/light_theme.dart';

void main() async {
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => Auth(),
        ),
      ],
      child: Consumer<Auth>(
        builder: (context, auth, chile) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'SMAN 6 BANDUNG CBT APPLICATION',
          theme: lightTheme,
          home: auth.isAuth
              ? const Home()
              : FutureBuilder(
                  future: auth.tryAutoLogin(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const SplashScreen();
                    } else {
                      return const LandingPage();
                    }
                  },
                ),
          routes: {
            Home.routeName: (context) => const Home(),
            SplashScreen.routeName: (context) => const SplashScreen(),
            LandingPage.routeName: (context) => const LandingPage(),
            LoginScreen.routeName: (context) => const LoginScreen(),
          },
        ),
      ),
    );
  }
}
