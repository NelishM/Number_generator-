import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final Random _random = Random();

  int _leftNumber = 0;
  int _rightNumber = 0;
  int _correct = 0;
  int _incorrect = 0;
  int _roundsPlayed = 0;
  String _message = 'Choose the greater number!';
  bool _gameOver = false;

  @override
  void initState() {
    super.initState();
    _generateNumbers();
  }

  void _generateNumbers() {
    _leftNumber = _random.nextInt(100) + 1;
    // Keep choosing until the two numbers are different.
    do {
      _rightNumber = _random.nextInt(100) + 1;
    } while (_rightNumber == _leftNumber);
  }

  void _chooseNumber(int chosenNumber) {
    if (_gameOver) {
      return;
    }

    final int greaterNumber = _leftNumber > _rightNumber
        ? _leftNumber
        : _rightNumber;
    final bool isCorrect = chosenNumber == greaterNumber;

    setState(() {
      if (isCorrect) _correct++;
      if (!isCorrect) _incorrect++;
      _message = isCorrect ? 'Correct!' : 'Incorrect!';

      _roundsPlayed++;
      if (_roundsPlayed == 10) {
        _gameOver = true;
      } else {
        _generateNumbers();
      }
    });
  }

  void _restartGame() {
    setState(() {
      _correct = 0;
      _incorrect = 0;
      _roundsPlayed = 0;
      _message = 'Choose the greater number!';
      _gameOver = false;
      _generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Choose the larger number',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              '$_roundsPlayed/10 rounds',
              key: const ValueKey('round-count'),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 160,
                    child: ElevatedButton(
                      key: const ValueKey('number-button-left'),
                      onPressed: _gameOver
                          ? null
                          : () => _chooseNumber(_leftNumber),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        disabledBackgroundColor: Colors.blue,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      child: Text(
                        '$_leftNumber',
                        style: const TextStyle(fontSize: 44),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SizedBox(
                    height: 160,
                    child: ElevatedButton(
                      key: const ValueKey('number-button-right'),
                      onPressed: _gameOver
                          ? null
                          : () => _chooseNumber(_rightNumber),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        disabledBackgroundColor: Colors.green,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                      child: Text(
                        '$_rightNumber',
                        style: const TextStyle(fontSize: 44),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              _message,
              key: const ValueKey('game-message'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      const Text('Correct'),
                      Text(
                        '$_correct',
                        key: const ValueKey('correct-count'),
                        style: const TextStyle(fontSize: 24),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      const Text('Incorrect'),
                      Text(
                        '$_incorrect',
                        key: const ValueKey('incorrect-count'),
                        style: const TextStyle(fontSize: 24),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (_gameOver) ...[
              const SizedBox(height: 12),
              Text(
                _correct >= 7 ? 'YOU WIN!' : 'YOU LOSE!',
                key: const ValueKey('final-result'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: _restartGame,
              child: const Text('Restart'),
            ),
          ],
        ),
      ),
    );
  }
}
