import 'package:flutter/material.dart';
import 'my_drawer.dart';

class ExercicesPage extends StatelessWidget {
  final List<String> exercices = [
    'Squats - 4 séries x 12 reps',
    'Pompes - 3 séries x 15 reps',
    'Fentes - 3 séries x 10 reps',
    'Gainage - 3 séries x 1 minute',
    'Burpees - 4 séries x 10 reps',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Exercices Sportifs'), backgroundColor: Colors.green.shade700, foregroundColor: Colors.white),
      drawer: MyDrawer(),
      body: ListView.builder(
        itemCount: exercices.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(8.0),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: Colors.green.shade700, child: Text('${index + 1}', style: TextStyle(color: Colors.white))),
              title: Text(exercices[index], style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              trailing: Icon(Icons.check_circle_outline, color: Colors.grey),
            ),
          );
        },
      ),
    );
  }
}