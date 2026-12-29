import 'package:material_ui/material_ui.dart';
import 'package:tarefando/widgets/task_edit.dart';
import 'package:tarefando/widgets/task_item.dart';

import '../models/task.dart';

class TaskList extends StatefulWidget {
  const TaskList({
    super.key,
    required this.tasks,
    required this.onUpdate,
    required this.onDelete,
  });

  final List<Task> tasks;
  final ValueChanged<Task> onUpdate;
  final ValueChanged<String> onDelete;

  @override
  State<TaskList> createState() => _TaskListState();
}

class _TaskListState extends State<TaskList> {
  List<Task> get tasks => widget.tasks;
  String? _editingTaskId;

  void updateTask(String taskId) {
    setState(() {
      _editingTaskId = _editingTaskId == taskId ? null : taskId;
    });
  }

  void _saveTask(Task updated) {
    widget.onUpdate(updated);
    setState(() {
      _editingTaskId = null;
    });
  }

  Future<void> _confirmDelete(Task task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Excluir tarefa?'),
        content: Text('"${task.title}" será removida.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            style: TextButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmed == true) widget.onDelete(task.id);
  }

  void _toggleTask(Task task) {
    widget.onUpdate(
      Task(id: task.id, title: task.title, isCompleted: !task.isCompleted),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Center(
        child: Text(
          'Você ainda não tem tarefas',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      );
    }

    return Material(
      type: MaterialType.transparency,
      clipBehavior: Clip.hardEdge,
      child: ListView.builder(
        padding: const EdgeInsets.only(bottom: 16),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return task.id == _editingTaskId
              ? TaskEdit(
                  key: ValueKey(task.id),
                  task: task,
                  onUpdate: _saveTask,
                )
              : TaskItem(
                  key: ValueKey(task.id),
                  task: task,
                  onPressed: () => updateTask(task.id),
                  label: 'Editar',
                  onDelete: () => _confirmDelete(task),
                  onToggle: () => _toggleTask(task),
                );
        },
      ),
    );
  }
}
