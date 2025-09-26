import 'package:dartz/dartz.dart';
import 'package:flutter_notes_app/core/errors/exeptions.dart';
import 'package:flutter_notes_app/core/errors/failures.dart';
import 'package:flutter_notes_app/features/notes/data/datasources/notes_local_data_source.dart';
import 'package:flutter_notes_app/features/notes/data/models/note_model.dart';
import 'package:flutter_notes_app/features/notes/domain/entities/note.dart';
import 'package:flutter_notes_app/features/notes/domain/repositories/notes_repository.dart';

class NotesRepositoryImpl implements NotesRepository {
  final NoteLocalDataSource localDataSource;

  NotesRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Note>>> getAllNotes() async {
    try {
      final localNotes = await localDataSource.getNotes();

      return Right(localNotes);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> addNote(Note note) async {
    // Convert the Note entity to a NoteModel to interact with the data layer.
    final noteModel = NoteModel(
      id: note.id,
      title: note.title,
      content: note.content,
      createdAt: note.createdAt,
      updatedAt: note.updatedAt,
    );
    try {
      await localDataSource.addNote(noteModel);
      return Right(unit); // 'unit' represents a void success type in dartz
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> updateNote(Note note) async {
    final noteModel = NoteModel(
      id: note.id,
      title: note.title,
      content: note.content,
      createdAt: note.createdAt,
      updatedAt: note.updatedAt,
    );
    try {
      await localDataSource.updateNote(noteModel);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> deleteNote(int id) async {
    try {
      await localDataSource.deleteNote(id);
      return Right(unit);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
