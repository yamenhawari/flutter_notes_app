import 'package:dartz/dartz.dart';
import 'package:flutter_notes_app/core/errors/failures.dart';
import 'package:flutter_notes_app/features/notes/domain/entities/note.dart';

abstract class NotesRepository {
  Future<Either<Failure, List<Note>>> getAllNotes();
  Future<Either<Failure, Unit>> addNote(Note note);
  Future<Either<Failure, Unit>> updateNote(Note note);
  Future<Either<Failure, Unit>> deleteNote(int id);
}
