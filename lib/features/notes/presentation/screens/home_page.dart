import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_notes_app/features/notes/domain/entities/note.dart';
import 'package:flutter_notes_app/features/notes/presentation/bloc/cubit/notes_cubit.dart';
import 'package:flutter_notes_app/features/notes/presentation/screens/note_page.dart';
import 'package:flutter_notes_app/features/notes/presentation/widgets/note_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        onPressed: () => _addNoteButtonPressed(context),
        backgroundColor: Colors.orange,
        child: Icon(Icons.add, color: Colors.white),
      ),

      body: Column(
        children: [
          SizedBox(height: 40),
          Text(
            "Notes",
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: BlocConsumer<NotesCubit, NotesState>(
              builder: (context, state) {
                if (state is LoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is NotesLoaded) {
                  final notes = state.notes;
                  if (notes.isEmpty) {
                    return const Center(child: Text('No notes available.'));
                  } else {
                    return GridView.builder(
                      itemCount: notes.length,
                      itemBuilder: (context, index) {
                        final note = notes[index];
                        return InkWell(
                          child: NoteWidget(note: note),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => NotePage(note: note),
                            ),
                          ),
                          onLongPress: () => showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Delete Note'),
                              content: const Text(
                                'Are you sure you want to delete this note?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(),
                                  child: const Text('Cancel'),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    context
                                        .read<NotesCubit>()
                                        .deleteExistingNote(note.id!);
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text('Delete'),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                      ),
                    );
                  }
                } else if (state is NotesErrorState) {
                  return Center(child: Text(state.message));
                }
                return const Center(child: Text('Welcome to Notes App'));
              },
              listener: (BuildContext context, NotesState state) {
                if (state is NoteOperationSuccess) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  void _addNoteButtonPressed(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        final formKey = GlobalKey<FormState>();
        final titleController = TextEditingController();
        final contentController = TextEditingController();

        return AlertDialog(
          title: const Text('Add Note'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Title is required'
                      : null,
                ),
                TextFormField(
                  minLines: 7,
                  maxLines: 8,
                  controller: contentController,
                  decoration: const InputDecoration(labelText: 'Content'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Content is required'
                      : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Note note = Note(
                    title: titleController.text,
                    content: contentController.text,
                    createdAt: DateTime.now(),
                    updatedAt: DateTime.now(),
                  );
                  BlocProvider.of<NotesCubit>(context).addNewNote(note);
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
    //? refresh after add
  }
}
