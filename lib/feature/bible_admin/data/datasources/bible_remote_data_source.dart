import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/chapter_model.dart';

abstract class BibleRemoteDataSource {
  Future<void> addChapter({
    required String bookName,
    required String testament,
    required ChapterModel chapter,
  });
}

class BibleRemoteDataSourceImpl implements BibleRemoteDataSource {
  final FirebaseFirestore firestore;

  BibleRemoteDataSourceImpl(this.firestore);

  @override
  Future<void> addChapter({
    required String bookName,
  required String testament,
    required ChapterModel chapter,
  }) async {
    await firestore
        .collection('Bible')
        .doc(testament) // Use testament to organize chapters
        .collection(bookName)
        .doc(chapter.name)
        .set(chapter.toMap());
  }
}
