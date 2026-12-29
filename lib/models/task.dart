class Task {
  final String id;
  final String title;
  final bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.isCompleted,
  });

  factory Task.fromMap(String id, Map<String, dynamic> map) {
    return Task(
      id: id,
      title: map['title'] as String,
      isCompleted: map['isCompleted'] as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'isCompleted': isCompleted,
    };
  }

  static List<Task> listFromMap(Map<String, dynamic> map) {
    return map.entries
        .where((entry) => entry.value != null)
        .map(
          (entry) =>
              Task.fromMap(entry.key, entry.value as Map<String, dynamic>),
        )
        .toList();
  }
}
