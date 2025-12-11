import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
void initState() {
  super.initState();
  _initialize();
}

Future<void> _initialize() async {
  final storage = const FlutterSecureStorage();
  final token = await storage.read(key: "token");

  Future.delayed(const Duration(seconds: 3), () {
    if (!mounted) return; // Prevent crash
    if (token != null && token.isNotEmpty) {
      context.go('/home');
    } else {
      context.go('/login');
    }
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(236, 234, 237, 1),
      body: Center(
        child: Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 219, 219, 219),
            borderRadius: BorderRadius.circular(40), // Bordes suaves
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Image.asset('assets/Logo_Softgreen.png', fit: BoxFit.cover),
          ),
        ),
      ),
    );
  }
}
