import 'package:flutter/material.dart';
import 'results_screen.dart';
import 'ball_mode_screen.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _questions = [];
  bool ballMode = false;

  void _addQuestion() {
    final question = _controller.text.trim();
    if (question.isNotEmpty) {
      setState(() {
        _questions.add(question);
        _controller.clear();
      });
    }
  }

  void _finish() {
    if (_questions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter at least one question.')),
      );
      return;
    }

    if (ballMode) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BallModeScreen(questions: _questions),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultsScreen(questions: _questions),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Questions'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Write your question',
              ),
              onSubmitted: (_) => _addQuestion(),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _addQuestion,
                    child: const Text('Next'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _finish,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text('Finish'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              title: const Text('Ball Selector Mode'),
              value: ballMode,
              onChanged: (val) => setState(() => ballMode = val ?? false),
            ),
          ],
        ),
      ),
    );
  }
}
