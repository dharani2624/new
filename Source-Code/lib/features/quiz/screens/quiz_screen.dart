import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

enum QuizDifficulty { easy, medium, difficult }

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const Map<QuizDifficulty, List<_QuizQuestion>> _bank = {
    QuizDifficulty.easy: [
      _QuizQuestion(
        question: 'Which bin is commonly used for organic kitchen waste?',
        options: ['Green (Wet Waste)', 'Blue (Dry Waste)', 'Red (Hazardous)'],
        correctIndex: 0,
        explanation: 'Green bins are designated for biodegradable wet waste.',
      ),
      _QuizQuestion(
        question: 'What is India’s single 24x7 national emergency number?',
        options: ['112', '199', '155'],
        correctIndex: 0,
        explanation: '112 is the integrated national emergency response helpline.',
      ),
      _QuizQuestion(
        question: 'Which department typically handles birth and death certificates?',
        options: ['Civil Registry', 'Town Planning', 'Electrical Wing'],
        correctIndex: 0,
        explanation: 'The Civil Registry records births and deaths officially.',
      ),
    ],
    QuizDifficulty.medium: [
      _QuizQuestion(
        question: 'Which document is usually needed to check online property tax dues?',
        options: [
          'Property Assessment / Holding Number',
          'Driving Licence',
          'Passport Number',
        ],
        correctIndex: 0,
        explanation:
            'Your assessment or holding number uniquely identifies the property.',
      ),
      _QuizQuestion(
        question: 'Before starting residential construction, you should obtain:',
        options: [
          'Trade Licence',
          'Building Permission',
          'Vehicle Registration',
        ],
        correctIndex: 1,
        explanation:
            'Building permission confirms plans follow local zoning and safety bylaws.',
      ),
      _QuizQuestion(
        question: 'Which portal is referenced for civil registration in India?',
        options: ['crsorgi.gov.in', 'example.com', 'localshop.in'],
        correctIndex: 0,
        explanation:
            'crsorgi.gov.in is the official Civil Registration System portal.',
      ),
    ],
    QuizDifficulty.difficult: [
      _QuizQuestion(
        question: 'When applying for a municipal trade licence, which is typically required?',
        options: [
          'Business premises proof / lease deed',
          'School transfer certificate',
          'Train ticket receipt',
        ],
        correctIndex: 0,
        explanation:
            'Municipalities verify the commercial premises and applicable NOCs.',
      ),
      _QuizQuestion(
        question: 'Who prepares the architectural drawings submitted for building approval?',
        options: [
          'A registered architect / licensed engineer',
          'Any neighbor',
          'The local courier',
        ],
        correctIndex: 0,
        explanation:
            'Approved drawings must meet local building bylaws and safety standards.',
      ),
      _QuizQuestion(
        question: 'Why should citizens verify exact fees and timelines on official portals?',
        options: [
          'Rules and fees vary by state and municipality',
          'Fees are always identical worldwide',
          'No documents are ever needed',
        ],
        correctIndex: 0,
        explanation:
            'Each municipal corporation sets its own bylaws, fees, and SLA timelines.',
      ),
    ],
  };

  QuizDifficulty? _selectedLevel;
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  String _labelFor(QuizDifficulty level) {
    switch (level) {
      case QuizDifficulty.easy:
        return 'Easy';
      case QuizDifficulty.medium:
        return 'Medium';
      case QuizDifficulty.difficult:
        return 'Difficult';
    }
  }

  Color _colorFor(QuizDifficulty level) {
    switch (level) {
      case QuizDifficulty.easy:
        return AppTheme.accentTeal;
      case QuizDifficulty.medium:
        return AppTheme.alertAmber;
      case QuizDifficulty.difficult:
        return AppTheme.emergencyRed;
    }
  }

  void _startLevel(QuizDifficulty level) {
    setState(() {
      _selectedLevel = level;
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    final questions = _bank[_selectedLevel!]!;
    setState(() {
      _selectedOption = index;
      if (index == questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    final questions = _bank[_selectedLevel!]!;
    setState(() {
      if (_currentIndex < questions.length - 1) {
        _currentIndex++;
        _selectedOption = null;
      } else {
        _finished = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _selectedLevel == null
              ? 'Civic Awareness Quiz'
              : 'Quiz • ${_labelFor(_selectedLevel!)}',
        ),
        actions: [
          if (_selectedLevel != null)
            IconButton(
              tooltip: 'Change Level',
              icon: const Icon(Icons.tune_rounded),
              onPressed: () => setState(() => _selectedLevel = null),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _selectedLevel == null
            ? _buildLevelPicker(context)
            : _finished
                ? _buildSummary(context)
                : _buildQuestion(context),
      ),
    );
  }

  Widget _buildLevelPicker(BuildContext context) {
    return ListView(
      children: [
        Text(
          'Choose Difficulty Level',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Test your knowledge of municipality services and government procedures.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 18),
        ...QuizDifficulty.values.map((level) {
          final color = _colorFor(level);
          final count = _bank[level]!.length;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                leading: CircleAvatar(
                  backgroundColor: color.withOpacity(0.12),
                  child: Icon(Icons.quiz_outlined, color: color),
                ),
                title: Text(
                  _labelFor(level),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('$count multiple-choice questions'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => _startLevel(level),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final questions = _bank[_selectedLevel!]!;
    final q = questions[_currentIndex];
    final answered = _selectedOption != null;

    return ListView(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${_currentIndex + 1} of ${questions.length}',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.civicBlue,
                  ),
            ),
            Text(
              'Score: $_score',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.primaryNavy,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: (_currentIndex + 1) / questions.length,
            minHeight: 6,
            backgroundColor: AppTheme.cardBorder,
            color: _colorFor(_selectedLevel!),
          ),
        ),
        const SizedBox(height: 18),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              q.question,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(q.options.length, (i) {
          final isCorrect = i == q.correctIndex;
          final isSelected = i == _selectedOption;
          Color borderColor = AppTheme.cardBorder;
          Color bgColor = Colors.white;
          IconData? trailingIcon;

          if (answered) {
            if (isCorrect) {
              borderColor = AppTheme.accentTeal;
              bgColor = AppTheme.accentTeal.withOpacity(0.1);
              trailingIcon = Icons.check_circle_outline;
            } else if (isSelected) {
              borderColor = AppTheme.emergencyRed;
              bgColor = AppTheme.emergencyRed.withOpacity(0.1);
              trailingIcon = Icons.cancel_outlined;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () => _selectOption(i),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: borderColor,
                      width: answered && (isCorrect || isSelected) ? 1.6 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          q.options[i],
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                      if (trailingIcon != null)
                        Icon(
                          trailingIcon,
                          color: isCorrect
                              ? AppTheme.accentTeal
                              : AppTheme.emergencyRed,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (answered) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.civicBlue.withOpacity(0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.civicBlue.withOpacity(0.2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 18,
                  color: AppTheme.civicBlue,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    q.explanation,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _nextQuestion,
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: Text(
                _currentIndex < questions.length - 1
                    ? 'Next Question'
                    : 'View Results',
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSummary(BuildContext context) {
    final total = _bank[_selectedLevel!]!.length;
    return Center(
      child: Card(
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
              const SizedBox(height: 14),
              Text(
                '${_labelFor(_selectedLevel!)} Level Completed!',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'You scored $_score out of $total',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.civicBlue,
                    ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _startLevel(_selectedLevel!),
                  icon: const Icon(Icons.replay_rounded, size: 18),
                  label: const Text('Retry Level'),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => setState(() => _selectedLevel = null),
                  child: const Text('Choose Another Level'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
