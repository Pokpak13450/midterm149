import 'package:flutter/material.dart';
import 'screens/home.dart';

void main() {
  runApp(const Cet149Store());
}

class Cet149Store extends StatelessWidget {
  const Cet149Store({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "CET STORE 149",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}
