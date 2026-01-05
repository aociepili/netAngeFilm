import 'package:flutter/material.dart';
import 'package:netflix/pages/home.dart';
import 'package:netflix/pages/loadind_page.dart';
import 'package:netflix/pages/onboarding_page.dart';
import 'package:netflix/pages/sign_in_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => LoadingPage(),
        '/home': (context) => HomePage(),
        '/onboarding': (context) => OnboardingPage(),
        '/signin': (context) => SigninPage(),
      },
    );
  }
}
