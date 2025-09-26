import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_notes_app/core/messages/error_messages.dart';
import 'package:flutter_notes_app/core/messages/success_message.dart';
import 'package:flutter_notes_app/features/notes/domain/entities/note.dart';
import 'package:flutter_notes_app/features/notes/domain/usecases/add_note.dart';
import 'package:flutter_notes_app/features/notes/domain/usecases/delete_note.dart';
import 'package:flutter_notes_app/features/notes/domain/usecases/get_all_notes.dart';
import 'package:flutter_notes_app/features/notes/domain/usecases/update_note.dart';

part 'notes_state.dart';

class NotesCubit extends Cubit<NotesState> {
  final GetAllNotes getNotes;
  final AddNote addNote;
  final UpdateNote updateNote;
  final DeleteNote deleteNote;
  NotesCubit({
    required this.getNotes,
    required this.addNote,
    required this.updateNote,
    required this.deleteNote,
  }) : super(LoadingState());
  getAllNotes() async {
    emit(LoadingState());
    final failureOrNotes = await getNotes();
    failureOrNotes.fold(
      (failure) =>
          emit(NotesErrorState(message: ErrorMessages.failedToFetchNotes)),
      (notes) => emit(NotesLoaded(notes: notes)),
    );
  }

  addNewNote(Note note) async {
    final failureOrSuccess = await addNote(note);
    failureOrSuccess.fold(
      (failure) =>
          emit(NotesErrorState(message: ErrorMessages.failedToAddNote)),
      (_) => emit(NoteOperationSuccess(message: SuccessMessages.noteAdded)),
    );
    getAllNotes();
  }

  updateExistingNote(Note note) async {
    final failureOrSuccess = await updateNote(note);
    failureOrSuccess.fold(
      (failure) =>
          emit(NotesErrorState(message: ErrorMessages.failedToUpdateNote)),
      (_) => emit(NoteOperationSuccess(message: SuccessMessages.noteUpdated)),
    );
    getAllNotes();
  }

  deleteExistingNote(int id) async {
    final failureOrSuccess = await deleteNote(id);
    failureOrSuccess.fold(
      (failure) =>
          emit(NotesErrorState(message: ErrorMessages.failedToDeleteNote)),
      (_) => emit(NoteOperationSuccess(message: SuccessMessages.noteDeleted)),
    );
    getAllNotes();
  }
}
