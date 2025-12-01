import 'package:crave/heropages/animated_hero.dart';
import 'package:crave/homescreen/application/pages/homescreen.dart';
import 'package:crave/tabs/more.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crave',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'SF Pro Display', // or your preferred font
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: AnimatedHeroPage(),
    );
  }
}
