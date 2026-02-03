import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/ejercicio1_screen.dart';
import 'screens/ejercicio2_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Examen Grupo 1',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,     // ekimanos esde deuf
      initialRoute: '/',

      routes: {
        '/': (context) => const HomeScreen(),
        '/ejercicio1': (context) => const Ejercicio1Screen(),
        '/ejercicio2': (context) => const Ejercicio2Screen(),
      },
    );
  }
}