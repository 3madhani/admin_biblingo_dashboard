

import '../../domain/entities/chapter_entity.dart';

abstract class AddChapterEvent {}

class SubmitChapterEvent extends AddChapterEvent {
  final String bookName;
  final String testament;
  final ChapterEntity chapter;

  SubmitChapterEvent({ required this.testament, required this.bookName, required this.chapter});
}
