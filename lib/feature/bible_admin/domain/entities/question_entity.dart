class QuestionEntity {
  final String question;
  final Map<String, bool> answers; // answer → isCorrect

  const QuestionEntity({required this.question, required this.answers});
}
