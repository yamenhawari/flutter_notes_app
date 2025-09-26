📝 Flutter Notes App

A minimalist yet scalable Notes App built with Flutter, using Clean Architecture, Bloc for state management, and Sqflite for local data persistence. This app allows users to:
- ➕ Add new notes
- ✏️ Update existing notes
- 🗑️ Delete notes
- 📋 View all saved notes

📦 Tech Stack
- Flutter: UI framework
- Bloc: State management
- Sqflite: Local SQLite database
- GetIt: Dependency injection
- Clean Architecture: Layered separation of concerns

🧠 Architecture Overview
This project follows Clean Architecture principles:
lib/
├── core/                         # Common utilities, constants, and shared logic
├── features/
│   └── notes/
│       ├── data/                 # Models, data sources, and repository implementations
│       ├── domain/               # Entities and use case definitions
│       ├── presentation/         # UI widgets, screens, and Bloc logic
├── injection_container.dart  # Dependency injection setup for notes feature     

🚀 Getting Started
- Clone the repo:
``` bash
git clone https://github.com/your-username/flutter-notes-app.git
cd flutter-notes-app
```

- Install dependencies:
``` bash
flutter pub get
```

- Run the app 
``` bash
flutter run
```



# flutter_notes_app
# flutter_notes_app
