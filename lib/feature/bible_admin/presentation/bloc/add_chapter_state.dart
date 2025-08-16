abstract class AddChapterState {}

class AddChapterInitial extends AddChapterState {}

class AddChapterLoading extends AddChapterState {}

class AddChapterSuccess extends AddChapterState {}

class AddChapterFailure extends AddChapterState {
  final String message;

  AddChapterFailure(this.message);
}
