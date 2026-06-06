import 'package:flutter/material.dart';
import 'profil_page.dart';
import 'calcul_page.dart';
import 'exercices_page.dart';

void main() { runApp(MyApp()); }

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Sport IMC',
      initialRoute: '/profil',
      routes: {
        '/profil': (context) => ProfilPage(),
        '/calcul': (context) => CalculPage(),
        '/exercices': (context) => ExercicesPage(),
      },
    );
  }
}