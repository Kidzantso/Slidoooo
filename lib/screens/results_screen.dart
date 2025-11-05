import 'package:flutter/material.dart';
import 'welcome_screen.dart';
import 'dart:math';

class ResultsScreen extends StatelessWidget {
  final List<String> questions;
  const ResultsScreen({super.key, required this.questions});

  @override
  Widget build(BuildContext context) {
    final shuffled = List<String>.from(questions)..shuffle(Random());

    return Scaffold(
      appBar: AppBar(title: const Text('All Questions'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: shuffled.length,
          itemBuilder: (context, index) {
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              elevation: 2,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.indigo,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(shuffled[index]),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const WelcomeScreen()),
            (route) => false,
          );
        },
        icon: const Icon(Icons.restart_alt),
        label: const Text('Restart'),
      ),
    );
  }
}
