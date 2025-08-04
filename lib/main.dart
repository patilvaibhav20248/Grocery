import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const GroceryApp());

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.indigo,
        colorScheme: ColorScheme.light(primary: CupertinoColors.systemIndigo),
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 253, 253),
      ),
      home: const HomeScreen(),
    );
  }
}