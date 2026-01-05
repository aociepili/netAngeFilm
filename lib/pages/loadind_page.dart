import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});
  @override
  State<LoadingPage> createState() {
    return LoadingPageState();
  }
}

class LoadingPageState extends State<LoadingPage> {
  @override
  void initState() {
    super.initState();
    loadAnimation();
  }

  Future<Timer> loadAnimation() async {
    // await Future.delayed(const Duration(milliseconds: 3500));
    return Timer(Duration(seconds: 3), onLoaded);
  }

  void onLoaded() {
    Navigator.of(context).pushReplacementNamed("/onboarding");
  }

  @override
  Widget build(BuildContext context) {
    // String msg = "Netflix - Home";
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Lottie.asset("assets/lotties/netflix.json", repeat: false),
      ),
    );
  }
}
