abstract class TaskRepository {
  Future<String> getTasks();

  Future<void> addTask(int id, Map<String, dynamic> data);

  Future<void> updateTask(int id, Map<String, dynamic> data);

  Future<void> deleteTask(int id);
}
