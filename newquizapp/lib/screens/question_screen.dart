import 'dart:async';
import 'package:flutter/material.dart';
import '../widgets/answer_option.dart';
import '../widgets/timer_ring.dart';
import '../utils/constants.dart';
import '../routes.dart';

class QuestionScreen extends StatefulWidget {
  final Map<String, dynamic>? data;
  const QuestionScreen({super.key, this.data});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int _index = 0;
  int remainingSeconds = 60;
  Timer? _timer;
  Map<int, String> selectedAnswers = {};

  // ✅ Sample question data (replace with your API or DB data)
  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Which planet is known as the Red Planet?',
      'options': ['Earth', 'Mars', 'Jupiter', 'Venus'],
      'answer': 'Mars',
    },
    {
      'question': 'What is the capital of France?',
      'options': ['London', 'Berlin', 'Paris', 'Rome'],
      'answer': 'Paris',
    },
    {
      'question': 'Who developed the theory of relativity?',
      'options': ['Newton', 'Einstein', 'Tesla', 'Edison'],
      'answer': 'Einstein',
    },
    {
      'question': 'What is the largest ocean on Earth?',
      'options': ['Atlantic', 'Indian', 'Arctic', 'Pacific'],
      'answer': 'Pacific',
    },
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    remainingSeconds = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        if (remainingSeconds > 0) {
          remainingSeconds--;
        } else {
          _nextQuestion();
        }
      });
    });
  }

  void _nextQuestion() {
    if (_index < questions.length - 1) {
      setState(() {
        _index++;
        _startTimer();
      });
    } else {
      _goToSubmit();
    }
  }

  void _prevQuestion() {
    if (_index > 0) {
      setState(() {
        _index--;
        _startTimer();
      });
    }
  }

  void _selectAnswer(String option) {
    setState(() {
      selectedAnswers[_index] = option;
    });
  }

  void _goToSubmit() {
    _timer?.cancel();
    Navigator.pushNamed(
      context,
      Routes.submit,
      arguments: {
        'answered': selectedAnswers.length,
        'total': questions.length,
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[_index];

    return Scaffold(
      appBar: AppBar(
        title: Text('Question ${_index + 1}/${questions.length}'),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Center(
              child: TimerRing(
                progress: remainingSeconds / 60,
                size: 40,
                color: Colors.purple,
                duration: const Duration(milliseconds: 500),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  question['question'],
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ...List.generate(question['options'].length, (i) {
              final option = question['options'][i];
              final isSelected = selectedAnswers[_index] == option;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: AnswerOption(
                  text: option,
                  isSelected: isSelected,
                  onTap: () => _selectAnswer(option),
                ),
              );
            }),
            const Spacer(),
            Row(
              children: [
                OutlinedButton(
                  onPressed: _index > 0 ? _prevQuestion : null,
                  child: const Text('Previous'),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: _index < questions.length - 1
                      ? _nextQuestion
                      : _goToSubmit,
                  child: Text(
                    _index < questions.length - 1 ? 'Next' : 'Submit',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
