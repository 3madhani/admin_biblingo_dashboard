import '../entities/chapter_entity.dart';

abstract class BibleRepository {
  Future<void> addChapter({
    required String testament,
    required String bookName,
    required ChapterEntity chapter,
  });
}
