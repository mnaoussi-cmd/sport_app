import 'package:flutter/material.dart';
import 'my_drawer.dart';

class CalculPage extends StatefulWidget {
  @override
  _CalculPageState createState() => _CalculPageState();
}

class _CalculPageState extends State<CalculPage> {
  final TextEditingController _poidsController = TextEditingController();
  final TextEditingController _tailleController = TextEditingController();
  double _resultat = 0;
  String _message = "";

  void _calculerIMC() {
    double poids = double.tryParse(_poidsController.text) ?? 0;
    double taille = double.tryParse(_tailleController.text) ?? 0;
    if (poids > 0 && taille > 0) {
      setState(() {
        _resultat = poids / (taille * taille);
        if (_resultat < 18.5) _message = "Poids insuffisant (Maigreur)";
        else if (_resultat < 25) _message = "Poids normal (Bonne santé)";
        else _message = "Surpoids";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Calculer IMC'), backgroundColor: Colors.green.shade700, foregroundColor: Colors.white),
      drawer: MyDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(controller: _poidsController, decoration: InputDecoration(labelText: 'Poids (kg)')),
            TextField(controller: _tailleController, decoration: InputDecoration(labelText: 'Taille (m) (ex: 1.75)')),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calculerIMC,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade700, foregroundColor: Colors.white),
              child: Text('Calculer'),
            ),
            SizedBox(height: 30),
            if (_resultat > 0) ...[
              Text('Votre IMC : ${_resultat.toStringAsFixed(1)}', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text(_message, style: TextStyle(fontSize: 18, color: Colors.green.shade900)),
            ]
          ],
        ),
      ),
    );
  }
}