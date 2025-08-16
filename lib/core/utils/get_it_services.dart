import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';

import '../../feature/bible_admin/data/datasources/bible_remote_data_source.dart';
import '../../feature/bible_admin/data/repository/bible_repository_impl.dart';
import '../../feature/bible_admin/domain/repository/bible_repository.dart';
import '../../feature/bible_admin/domain/usecases/add_chapter_usecase.dart';
import '../../feature/bible_admin/presentation/bloc/add_chapter_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! External
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  //! DataSources
  sl.registerLazySingleton<BibleRemoteDataSource>(
    () => BibleRemoteDataSourceImpl(sl()),
  );

  //! Repository
  sl.registerLazySingleton<BibleRepository>(() => BibleRepositoryImpl(sl()));

  //! UseCases
  sl.registerLazySingleton(() => AddChapterUseCase(sl()));

  //! Bloc
  sl.registerFactory(() => AddChapterBloc(sl()));
}
