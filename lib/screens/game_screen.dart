import 'package:flutter/material.dart';
import 'dart:math';

class GameScreen extends StatefulWidget {
  final String playerName;

  const GameScreen({super.key, required this.playerName});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // List of movie emoji challenges
  final List<Map<String, String>> _movies = [
    {'emoji': '🦁👑', 'movie': 'The Lion King'},
    {'emoji': '🕷️🧑', 'movie': 'Spider Man'},
    {'emoji': '🚢💔🌊', 'movie': 'Titanic'},
    {'emoji': '🧙‍♂️⚡🏰', 'movie': 'Harry Potter'},
    {'emoji': '🦖🦕🌋', 'movie': 'Jurassic Park'},
  ];

  int _currentIndex = 0;
  int _score = 0;
  final TextEditingController _answerController = TextEditingController();
  bool _showResult = false;
  bool _isCorrect = false;
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _movies.shuffle(); // randomize order
  }

  void _checkAnswer() {
    setState(() {
      String userAnswer = _answerController.text.trim().toLowerCase();
      String correctAnswer =
      _movies[_currentIndex]['movie']!.trim().toLowerCase();

      if (userAnswer == correctAnswer) {
        _isCorrect = true;
        _score += 1;
      } else {
        _isCorrect = false;
      }
      _showResult = true;
    });
  }

  void _nextQuestion() {
    setState(() {
      _showResult = false;
      _answerController.clear();
      if (_currentIndex < _movies.length - 1) {
        _currentIndex++;
      } else {
        _showGameOverDialog();
      }
    });
  }

  void _showGameOverDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text("🎉 Game Over!"),
        content: Text(
          "${widget.playerName}, your final score is $_score / ${_movies.length}",
          style: const TextStyle(fontSize: 18),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Back to Menu"),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _score = 0;
                _currentIndex = 0;
                _movies.shuffle();
                _showResult = false;
                _answerController.clear();
                Navigator.pop(context);
              });
            },
            child: const Text("Play Again"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final movie = _movies[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text("🎬 Guess The Moviemoji - ${widget.playerName}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Score: $_score / ${_movies.length}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Text(
              movie['emoji']!,
              style: const TextStyle(fontSize: 64),
            ),
            const SizedBox(height: 30),
            TextField(
              controller: _answerController,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: "Type the movie name...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (!_showResult)
              ElevatedButton(
                onPressed: _checkAnswer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                child: const Text(
                  "Submit 🎯",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            if (_showResult) ...[
              const SizedBox(height: 10),
              Text(
                _isCorrect ? "✅ Correct!" : "❌ Wrong! The answer was '${movie['movie']}'",
                style: TextStyle(
                  color: _isCorrect ? Colors.green : Colors.red,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple.shade700,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
                child: const Text(
                  "Next ➡️",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
