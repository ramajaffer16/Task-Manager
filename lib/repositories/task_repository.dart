import 'package:hive/hive.dart';
import '../models/task.dart';

class TaskRepository {
  static const String _boxName = 'tasks';
  Box<Task>? _box;

  Future<void> init() async {
    _box = await Hive.openBox<Task>(_boxName);
  }

  List<Task> getAllTasks() {
    return _box?.values.toList() ?? [];
  }

  Future<void> addTask(Task task) async {
    await _box?.put(task.id, task);
  }

  Future<void> updateTask(Task task) async {
    await _box?.put(task.id, task);
  }

  Future<void> deleteTask(String id) async {
    await _box?.delete(id);
  }

  Task? getTask(String id) {
    return _box?.get(id);
  }

  Future<void> deleteAllTasks() async {
    await _box?.clear();
  }
}
