import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/add_chapter_usecase.dart';
import 'add_chapter_event.dart';
import 'add_chapter_state.dart';

class AddChapterBloc extends Bloc<AddChapterEvent, AddChapterState> {
  final AddChapterUseCase addChapterUseCase;

  AddChapterBloc(this.addChapterUseCase) : super(AddChapterInitial()) {
    on<SubmitChapterEvent>(_onSubmitChapter);
  }

  Future<void> _onSubmitChapter(
    SubmitChapterEvent event,
    Emitter<AddChapterState> emit,
  ) async {
    emit(AddChapterLoading());

    try {
      await addChapterUseCase(testament: event.testament, bookName: event.bookName, chapter: event.chapter);
      emit(AddChapterSuccess());
    } catch (e) {
      emit(AddChapterFailure(e.toString()));
    }
  }
}
