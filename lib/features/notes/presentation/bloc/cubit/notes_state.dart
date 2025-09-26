part of 'notes_cubit.dart';

sealed class NotesState extends Equatable {
  const NotesState();

  @override
  List<Object> get props => [];
}

final class LoadingState extends NotesState {}

final class NotesLoaded extends NotesState {
  final List<Note> notes;

  const NotesLoaded({required this.notes});

  @override
  List<Object> get props => [notes];
}

final class NotesErrorState extends NotesState {
  final String message;

  const NotesErrorState({required this.message});
  @override
  List<Object> get props => [message];
}

final class NoteOperationSuccess extends NotesState {
  final String message;

  const NoteOperationSuccess({required this.message});

  @override
  List<Object> get props => [message];
}
