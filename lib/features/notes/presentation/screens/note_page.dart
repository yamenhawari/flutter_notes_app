import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_notes_app/features/notes/domain/entities/note.dart';
import 'package:flutter_notes_app/features/notes/presentation/bloc/cubit/notes_cubit.dart';

class NotePage extends StatefulWidget {
  final Note note;
  const NotePage({super.key, required this.note});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note.title);
    _contentController = TextEditingController(text: widget.note.content);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _saveNote(Note newNote) {
    context.read<NotesCubit>().updateExistingNote(newNote);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),

        actions: [
          IconButton(
            icon: Icon(Icons.check, size: 28, color: Colors.white),
            onPressed: () => _saveNote(
              Note(
                createdAt: widget.note.createdAt,
                updatedAt: DateTime.now(),
                id: widget.note.id,
                title: _titleController.text,
                content: _contentController.text,
              ),
            ),
            tooltip: 'Save',
          ),
        ],
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                hintText: "Title",
                border: InputBorder.none,
              ),
              maxLines: 1,
            ),
            Expanded(
              child: TextField(
                controller: _contentController,
                style: TextStyle(fontSize: 18),
                decoration: InputDecoration(
                  hintText: "Start typing...",
                  border: InputBorder.none,
                ),
                maxLines: null,
                expands: true,
                keyboardType: TextInputType.multiline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
