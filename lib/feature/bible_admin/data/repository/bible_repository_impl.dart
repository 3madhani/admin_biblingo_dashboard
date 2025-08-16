import '../../domain/entities/chapter_entity.dart';

import '../../domain/repository/bible_repository.dart';
import '../datasources/bible_remote_data_source.dart';
import '../models/chapter_model.dart';

class BibleRepositoryImpl implements BibleRepository {
  final BibleRemoteDataSource remoteDataSource;

  BibleRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> addChapter({
    required String bookName,
    required String testament,
    required ChapterEntity chapter,
  }) async {
    final model = ChapterModel(
      name: chapter.name,
      chapterText: chapter.chapterText,
      questions: chapter.questions,
    );
    await remoteDataSource.addChapter( testament: testament, bookName: bookName, chapter: model);
  }
}
