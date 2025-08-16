import 'question_entity.dart';

class ChapterEntity {
  final String name;
  final String chapterText;
  final List<QuestionEntity> questions;

  const ChapterEntity({
    required this.name,
    required this.chapterText,
    required this.questions,
  });
}
