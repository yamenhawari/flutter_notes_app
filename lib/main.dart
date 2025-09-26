import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_notes_app/features/notes/presentation/bloc/cubit/notes_cubit.dart';
import 'package:flutter_notes_app/features/notes/presentation/screens/home_page.dart';
import 'injection_container.dart' as di;

void main() async {
  await di.init();
  runApp(
    BlocProvider(
      create: (context) => NotesCubit(
        getNotes: di.sl(),
        addNote: di.sl(),
        updateNote: di.sl(),
        deleteNote: di.sl(),
      )..getAllNotes(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      home: const HomePage(),
    );
  }
}
