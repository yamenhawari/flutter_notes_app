import 'package:dartz/dartz.dart';
import 'package:flutter_notes_app/core/errors/failures.dart';
import 'package:flutter_notes_app/features/notes/domain/repositories/notes_repository.dart';

class DeleteNote {
  final NotesRepository repository;

  DeleteNote({required this.repository});

  Future<Either<Failure, Unit>> call(int id) {
    return repository.deleteNote(id);
  }
}
