import 'package:flutter/material.dart';
import 'package:todoapp/pages/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(

        appBarTheme: AppBarTheme(
          backgroundColor: Color.fromRGBO(10, 182, 171, 0.7),
          foregroundColor: Colors.black,
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18
          ),
        ),
        // Définir la couleur par défaut de TOUS les textes
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),   // Texte principal
          bodyMedium: TextStyle(color: Colors.white),
          bodySmall: TextStyle(color: Colors.white70),// Texte secondaire
          titleLarge: TextStyle(color: Colors.black),    // Titres
          titleMedium: TextStyle(color: Colors.black),
          labelLarge: TextStyle(color: Colors.black87),  // Boutons
        ),

      ),
        debugShowCheckedModeBanner: false,
        title: "Todo list",
        home: HomeScreen()
    );
  }
}
