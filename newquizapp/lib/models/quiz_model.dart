class QuizModel {
  final String id;
  final String title;
  final String category;
  final int timeLimitMins;
  final int totalQuestions;
  final int totalMarks;
  final double progress;
  final String description;

  QuizModel({
    required this.id,
    required this.title,
    required this.category,
    required this.timeLimitMins,
    required this.totalQuestions,
    required this.totalMarks,
    required this.progress,
    required this.description,
  });
}
