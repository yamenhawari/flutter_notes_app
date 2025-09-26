import 'package:dartz/dartz.dart';
import 'package:flutter_notes_app/core/errors/failures.dart';
import 'package:flutter_notes_app/features/notes/domain/entities/note.dart';
import 'package:flutter_notes_app/features/notes/domain/repositories/notes_repository.dart';

class GetAllNotes {
  final NotesRepository repository;

  GetAllNotes({required this.repository});

  Future<Either<Failure, List<Note>>> call() {
    return repository.getAllNotes();
  }
}
