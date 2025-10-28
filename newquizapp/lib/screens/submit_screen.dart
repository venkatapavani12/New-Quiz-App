import 'package:flutter/material.dart';
import '../routes.dart';
import '../widgets/gradient_button.dart';

class SubmitScreen extends StatelessWidget {
  final Map<String, dynamic>? data;
  const SubmitScreen({super.key, this.data});

  @override
  Widget build(BuildContext context) {
    final answered = data?['answered'] ?? 0;
    final total = data?['total'] ?? 10;
    return Scaffold(
      appBar: AppBar(title: const Text('Submit Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 30),
            Text(
              'You answered $answered/$total',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            const Text(
              'Are you sure you want to submit now? You will not be able to change answers after submission.',
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Review Answers'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: GradientButton(
                    text: 'Submit Quiz',
                    onPressed: () => Navigator.pushReplacementNamed(
                      context,
                      Routes.result,
                      arguments: {'score': 85, 'total': 100},
                    ),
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
