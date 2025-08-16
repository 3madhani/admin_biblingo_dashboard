import '../../domain/entities/chapter_entity.dart';
import 'question_model.dart';

class ChapterModel extends ChapterEntity {
  const ChapterModel({
    required super.name,
    required super.chapterText,
    required super.questions,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'chapter_text': chapterText,
      'questions_count': questions.length,
      'questions': (questions as List<QuestionModel>)
          .map((e) => e.toMap())
          .toList(),
    };
  }
}
