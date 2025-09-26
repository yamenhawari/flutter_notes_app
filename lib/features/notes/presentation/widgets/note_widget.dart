import 'package:flutter/material.dart';
import 'package:flutter_notes_app/features/notes/domain/entities/note.dart';

class NoteWidget extends StatelessWidget {
  final Note note;
  const NoteWidget({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          SizedBox(height: 10),
          Row(
            children: [
              SizedBox(width: 10),
              Text(
                note.title.length <= 18
                    ? note.title
                    : '${note.title.substring(0, 18)}...',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Padding(
            padding: note.content.length >= 80
                ? const EdgeInsets.only(top: 2.0, right: 8.0, left: 8)
                : EdgeInsetsGeometry.only(top: 2.0, right: 88.0, left: 8),
            child: Text(
              style: TextStyle(fontSize: 15),
              note.content.length <= 110
                  ? note.content
                  : '${note.content.substring(0, 110)}...',
            ),
          ),
        ],
      ),
    );
  }
}
