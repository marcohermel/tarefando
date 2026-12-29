abstract class TaskRepository {
  Future<String> getTasks();

  Future<String> addTask(Map<String, dynamic> data);

  Future<void> updateTask(String id, Map<String, dynamic> data);

  Future<void> deleteTask(String id);
}
