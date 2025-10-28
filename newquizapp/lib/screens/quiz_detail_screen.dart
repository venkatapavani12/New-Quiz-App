import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import '../widgets/gradient_button.dart';
import '../utils/constants.dart';
import '../routes.dart';

class QuizDetailScreen extends StatelessWidget {
  final Map<String, dynamic>? data;
  const QuizDetailScreen({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    final quiz = data != null ? data!['quiz'] as QuizModel : null;
    return Scaffold(
      appBar: AppBar(title: Text(quiz?.title ?? 'Quiz Detail')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(quiz?.category ?? '', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 10),
            Text(quiz?.description ?? '', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Questions'), Text('${quiz?.totalQuestions ?? 0}')]),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Marks'), Text('${quiz?.totalMarks ?? 0}')]),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Time'), Text('${quiz?.timeLimitMins ?? 0} mins')]),
            ]),
            const Spacer(),
            GradientButton(text: 'Start Quiz', onPressed: () => Navigator.pushNamed(context, Routes.question, arguments: {'quiz': quiz})),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
