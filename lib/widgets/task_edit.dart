import 'package:material_ui/material_ui.dart';
import 'package:tarefando/models/task.dart';

class TaskEdit extends StatefulWidget {
  final Task task;
  final Function(Task) onUpdate;

  const TaskEdit({super.key, required this.task, required this.onUpdate});

  @override
  State<TaskEdit> createState() => _TaskEditState();
}

class _TaskEditState extends State<TaskEdit> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.task.title);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final updatedTask = Task(
      id: widget.task.id,
      title: _controller.text,
      isCompleted: widget.task.isCompleted,
    );
    widget.onUpdate(updatedTask);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Editar tarefa',
              ),
            ),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: _save,
            child: const Text('Salvar'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
