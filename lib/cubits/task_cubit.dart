import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';
import 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  final TaskRepository _repository;

  TaskCubit(this._repository) : super(TaskInitial());

  Future<void> loadTasks() async {
    try {
      emit(TaskLoading());
      final tasks = _repository.getAllTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError('Failed to load tasks: $e'));
    }
  }

  Future<void> addTask(String title, String description) async {
    try {
      final task = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        description: description,
        createdAt: DateTime.now(),
      );
      await _repository.addTask(task);
      await loadTasks();
    } catch (e) {
      emit(TaskError('Failed to add task: $e'));
    }
  }

  Future<void> toggleTaskCompletion(Task task) async {
    try {
      task.isCompleted = !task.isCompleted;
      await _repository.updateTask(task);
      await loadTasks();
    } catch (e) {
      emit(TaskError('Failed to update task: $e'));
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      await _repository.deleteTask(id);
      await loadTasks();
    } catch (e) {
      emit(TaskError('Failed to delete task: $e'));
    }
  }

  Future<void> deleteAllTasks() async {
    try {
      await _repository.deleteAllTasks();
      await loadTasks();
    } catch (e) {
      emit(TaskError('Failed to delete all tasks: $e'));
    }
  }
}
