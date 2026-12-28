import 'dart:convert';

import '../models/task.dart';
import '../repositories/task_repository.dart';

class TaskService {
  TaskService(this._repository);

  final TaskRepository _repository;

  Future<List<Task>> getTasks() async {
    return _decodeTasks(await _repository.getTasks());
  }

  Future<void> addTask(Task task) {
    return _repository.addTask(task.id, task.toMap());
  }

  Future<void> updateTask(Task task) {
    return _repository.updateTask(task.id, task.toMap());
  }

  Future<void> deleteTask(int id) {
    return _repository.deleteTask(id);
  }

  List<Task> _decodeTasks(String json) {
    final decoded = jsonDecode(json);
    final List<dynamic> items = switch (decoded) {
      Map() => decoded.values.toList(),
      List() => decoded,
      _ => [],
    };

    return Task.listFromMap(items.where((item) => item != null).toList())
      ..sort((a, b) => a.id.compareTo(b.id));
  }
}
