import 'dart:convert';

import '../models/task.dart';
import '../repositories/task_repository.dart';

class TaskService {
  TaskService(this._repository);

  final TaskRepository _repository;

  Future<List<Task>> getTasks() async {
    return _decodeTasks(await _repository.getTasks());
  }

  Future<Task> addTask(String title) async {
    final data = {'title': title, 'isCompleted': false};
    final id = await _repository.addTask(data);
    return Task.fromMap(id, data);
  }

  Future<void> updateTask(Task task) {
    return _repository.updateTask(task.id, task.toMap());
  }

  Future<void> deleteTask(String id) {
    return _repository.deleteTask(id);
  }

  List<Task> _decodeTasks(String json) {
    final decoded = jsonDecode(json);
    final Map<String, dynamic> map = switch (decoded) {
      Map<String, dynamic>() => decoded,
      List() => {
        for (var i = 0; i < decoded.length; i++) '$i': decoded[i],
      },
      _ => {},
    };

    return Task.listFromMap(map);
  }
}
