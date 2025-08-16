import '../entities/chapter_entity.dart';
import '../repository/bible_repository.dart';

class AddChapterUseCase {
  final BibleRepository repository;

  AddChapterUseCase(this.repository);

  Future<void> call({
    required String bookName,
    required String testament,
    required ChapterEntity chapter,
  }) async {
    await repository.addChapter(
      testament: testament,
      bookName: bookName,
      chapter: chapter,
    );
  }
}
