import '../../domain/entities/question_entity.dart';

class QuestionModel extends QuestionEntity {
  const QuestionModel({required super.question, required super.answers});

  Map<String, dynamic> toMap() {
    return {'question': question, 'answers': answers};
  }

  factory QuestionModel.fromMap(Map<String, dynamic> map) {
    return QuestionModel(
      question: map['question'] as String,
      answers: Map<String, bool>.from(map['answers']),
    );
  }
}
