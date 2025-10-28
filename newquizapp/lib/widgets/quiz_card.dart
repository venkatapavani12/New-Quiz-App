import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../models/quiz_model.dart';
import '../routes.dart';
import '../utils/constants.dart';

class QuizCard extends StatelessWidget {
  final QuizModel quiz;
  const QuizCard({super.key, required this.quiz});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, Routes.quizDetail, arguments: {'quiz': quiz}),
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14)),
          child: Row(
            children: [
              CircularPercentIndicator(
                radius: 48.0,
                lineWidth: 6.0,
                percent: quiz.progress,
                center: Text('${(quiz.progress * 100).toInt()}%'),
                progressColor: const Color(0xFF7C3AED),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(quiz.title, style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 6),
                    Text(quiz.description, style: Theme.of(context).textTheme.bodyMedium, maxLines: 2, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 6),
                    Row(children: [Icon(Icons.timer, size: 14), const SizedBox(width: 6), Text('${quiz.timeLimitMins} mins')])
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
