<<<<<<< HEAD
# Task-Manager
This is a Flutter project that I built which helps in Create, view, update, and delete tasks
=======
# Flutter Demo App

A Flutter application demonstrating BLoC (Cubit), GetIt, Hive, and GoRouter.

## Features

- **BLoC Pattern**: Uses Cubit for state management
- **Dependency Injection**: GetIt for service location
- **Local Storage**: Hive for persistent data storage
- **Navigation**: GoRouter for declarative routing
- **Task Management**: Create, read, update, and delete tasks

## Project Structure

```
lib/
├── core/
│   ├── router.dart           # GoRouter configuration
│   └── service_locator.dart  # GetIt dependency injection setup
├── cubits/
│   ├── task_cubit.dart       # Business logic for tasks
│   └── task_state.dart       # State definitions
├── models/
│   ├── task.dart             # Task model
│   └── task.g.dart           # Generated Hive adapter
├── repositories/
│   └── task_repository.dart  # Data layer for Hive operations
├── screens/
│   ├── home_screen.dart      # Main screen with task list
│   ├── add_task_screen.dart  # Screen to add new tasks
│   └── task_detail_screen.dart # Screen to view task details
└── main.dart                 # App entry point
```

## How to Run

1. Make sure you have Flutter installed (3.0.0 or higher)
2. Navigate to the project directory
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the app

## Technologies Used

- **flutter_bloc**: ^8.1.3 - State management
- **get_it**: ^7.6.4 - Dependency injection
- **hive**: ^2.2.3 - Local database
- **hive_flutter**: ^1.1.0 - Hive Flutter integration
- **go_router**: ^12.1.1 - Declarative routing

## Key Concepts Demonstrated

### 1. BLoC/Cubit Pattern
- `TaskCubit` manages the business logic
- `TaskState` defines different states (Loading, Loaded, Error)
- UI reacts to state changes automatically

### 2. GetIt Dependency Injection
- Services registered in `service_locator.dart`
- Repository registered as singleton
- Cubit registered as factory

### 3. Hive Local Storage
- `Task` model with Hive annotations
- Type adapter generated for serialization
- Repository pattern for data operations

### 4. GoRouter Navigation
- Declarative route definitions
- Path parameters for task details
- Type-safe navigation

## App Flow

1. **Home Screen**: Shows list of all tasks
2. **Add Task**: Navigate to form to create new task
3. **Task Details**: Tap on a task to view full details
4. **Complete/Delete**: Toggle completion or delete tasks

## Building for Production

```bash
flutter build apk --release  # For Android
flutter build ios --release  # For iOS
```

## Notes

- Data persists locally using Hive
- No internet connection required
- Clean architecture with separation of concerns
>>>>>>> be674ff (pushing the local repo to remote repo)
