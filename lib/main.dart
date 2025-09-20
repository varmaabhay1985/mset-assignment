import 'package:flutter/material.dart';
import 'package:mset_application_app/screens/home_screen.dart';
import 'package:mset_application_app/screens/login_email_screen.dart';
import 'package:mset_application_app/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(),
        '/login': (context) => LoginEmailScreen(),
        '/home': (context) => HomeScreen(),
      },
    );
  }
}
