import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _questions = [
    (
      'Which bin is used for organic kitchen waste?',
      ['Green (Wet Waste)', 'Blue (Dry Waste)', 'Red (Hazardous)'],
      0,
    ),
    (
      'What is the 24x7 fire & rescue emergency number?',
      ['100', '101', '108'],
      1,
    ),
    (
      'Paying annual property tax early typically offers:',
      ['A late penalty', 'An early-bird rebate', 'No change'],
      1,
    ),
  ];

  int _currentIndex = 0;
  int _score = 0;
  bool _finished = false;

  void _selectAnswer(int selectedIndex) {
    if (selectedIndex == _questions[_currentIndex].$3) {
      _score++;
    }
    setState(() {
      if (_currentIndex < _questions.length - 1) {
        _currentIndex++;
      } else {
        _finished = true;
      }
    });
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Civic Awareness Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _finished
            ? Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.emoji_events_outlined,
                        size: 56,
                        color: AppTheme.accentTeal,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Quiz Completed!',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'You scored $_score out of ${_questions.length}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _restartQuiz,
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text('Try Again'),
                      ),
                    ],
                  ),
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Question ${_currentIndex + 1} of ${_questions.length}',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppTheme.civicBlue,
                        ),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: (_currentIndex + 1) / _questions.length,
                    backgroundColor: AppTheme.cardBorder,
                    color: AppTheme.civicBlue,
                  ),
                  const SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        _questions[_currentIndex].$1,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(
                    _questions[_currentIndex].$2.length,
                    (i) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => _selectAnswer(i),
                          style: OutlinedButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.all(16),
                          ),
                          child: Text(_questions[_currentIndex].$2[i]),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
