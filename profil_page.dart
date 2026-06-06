import 'package:flutter/material.dart';
import 'my_drawer.dart';

class ProfilPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profil Sportif'), backgroundColor: Colors.green.shade700, foregroundColor: Colors.white),
      drawer: MyDrawer(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(radius: 55, backgroundColor: Colors.green.shade100, child: Icon(Icons.directions_run, size: 60, color: Colors.green.shade700)),
              SizedBox(height: 25),
              buildInfoRow('Nom', 'Alami'),
              buildInfoRow('Prénom', 'Yassine'),
              buildInfoRow('Âge', '22 ans'),
              buildInfoRow('Poids', '75 kg'),
              buildInfoRow('Taille', '1.75 m'),
              buildInfoRow('Objectif sportif', 'Prise de masse'),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInfoRow(String label, String value) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6.0, horizontal: 20.0),
      child: ListTile(
        title: Text(label, style: TextStyle(color: Colors.grey, fontSize: 14)),
        trailing: Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green.shade900)),
      ),
    );
  }
}