import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.green.shade700),
            child: Text('Application Sport', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          ),
          ListTile(
            leading: Icon(Icons.person, color: Colors.green.shade700),
            title: Text('Profil'),
            onTap: () => Navigator.pushReplacementNamed(context, '/profil'),
          ),
          ListTile(
            leading: Icon(Icons.calculate, color: Colors.green.shade700),
            title: Text('Calcul IMC'),
            onTap: () => Navigator.pushReplacementNamed(context, '/calcul'),
          ),
          ListTile(
            leading: Icon(Icons.fitness_center, color: Colors.green.shade700),
            title: Text('Exercices sportifs'),
            onTap: () => Navigator.pushReplacementNamed(context, '/exercices'),
          ),
        ],
      ),
    );
  }
}