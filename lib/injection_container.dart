import 'package:flutter_notes_app/features/notes/data/datasources/notes_local_data_source.dart';
import 'package:flutter_notes_app/features/notes/data/repositories/notes_repository_impl.dart';
import 'package:flutter_notes_app/features/notes/domain/repositories/notes_repository.dart';
import 'package:flutter_notes_app/features/notes/domain/usecases/add_note.dart';
import 'package:flutter_notes_app/features/notes/domain/usecases/delete_note.dart';
import 'package:flutter_notes_app/features/notes/domain/usecases/get_all_notes.dart';
import 'package:flutter_notes_app/features/notes/domain/usecases/update_note.dart';
import 'package:flutter_notes_app/features/notes/presentation/bloc/cubit/notes_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Notes
  sl.registerFactory(
    () => NotesCubit(
      getNotes: sl(),
      addNote: sl(),
      updateNote: sl(),
      deleteNote: sl(),
    ),
  );

  // Usecases
  sl.registerLazySingleton(() => GetAllNotes(repository: sl()));
  sl.registerLazySingleton(() => AddNote(repository: sl()));
  sl.registerLazySingleton(() => DeleteNote(repository: sl()));
  sl.registerLazySingleton(() => UpdateNote(repository: sl()));
  // Repository
  sl.registerLazySingleton<NotesRepository>(
    () => NotesRepositoryImpl(localDataSource: sl()),
  );
  // DataSources
  sl.registerLazySingleton<NoteLocalDataSource>(
    () => NoteLocalDataSourceImpl(),
  );
}
