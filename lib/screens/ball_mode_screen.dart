import 'dart:math';
import 'package:flutter/material.dart';
import 'welcome_screen.dart';

class BallModeScreen extends StatefulWidget {
  final List<String> questions;
  const BallModeScreen({super.key, required this.questions});

  @override
  State<BallModeScreen> createState() => _BallModeScreenState();
}

class _BallModeScreenState extends State<BallModeScreen>
    with SingleTickerProviderStateMixin {
  late List<String> remainingQuestions;
  late List<String> shownQuestions;
  String? currentQuestion;
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    remainingQuestions = List.from(widget.questions);
    shownQuestions = [];
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 2 * pi,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  void _nextBall() {
    if (remainingQuestions.isEmpty) return;

    _controller.forward(from: 0);
    Future.delayed(const Duration(milliseconds: 600), () {
      setState(() {
        final randomIndex = Random().nextInt(remainingQuestions.length);
        currentQuestion = remainingQuestions[randomIndex];
        shownQuestions.add(currentQuestion!);
        remainingQuestions.removeAt(randomIndex);
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool allShown = remainingQuestions.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('🎱 Lucky Ball Mode'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              flex: 4,
              child: Center(
                child: AnimatedBuilder(
                  animation: _rotationAnimation,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: _rotationAnimation.value,
                      child: child,
                    );
                  },
                  child: Container(
                    width: 220, // bigger ball
                    height: 220,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey,
                          blurRadius: 10,
                          offset: Offset(2, 5),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        '8',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 80,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: currentQuestion != null
                      ? Text(
                          currentQuestion!,
                          key: ValueKey(currentQuestion),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      : const Text(
                          'Press "Next Ball" to reveal a question',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                ),
              ),
            ),
            if (!allShown)
              ElevatedButton.icon(
                onPressed: _nextBall,
                icon: const Icon(Icons.casino),
                label: const Text('Next Ball'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 209, 209, 209),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 16,
                  ),
                  textStyle: const TextStyle(fontSize: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            if (allShown)
              const Text(
                "🎉 All questions revealed!",
                style: TextStyle(fontSize: 16, color: Colors.green),
              ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        height: 40,
        child: FloatingActionButton.extended(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => const WelcomeScreen()),
              (route) => false,
            );
          },
          icon: const Icon(Icons.restart_alt, size: 18),
          label: const Text('Restart', style: TextStyle(fontSize: 12)),
          extendedPadding: const EdgeInsets.symmetric(horizontal: 10),
        ),
      ),
    );
  }
}
