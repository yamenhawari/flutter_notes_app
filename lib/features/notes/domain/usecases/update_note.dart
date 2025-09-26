import 'package:dartz/dartz.dart';
import 'package:flutter_notes_app/core/errors/failures.dart';
import 'package:flutter_notes_app/features/notes/domain/entities/note.dart';
import 'package:flutter_notes_app/features/notes/domain/repositories/notes_repository.dart';

class UpdateNote {
  final NotesRepository repository;

  UpdateNote({required this.repository});

  Future<Either<Failure, Unit>> call(Note note) {
    return repository.updateNote(note);
  }
}
