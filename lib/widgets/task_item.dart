import 'package:material_ui/material_ui.dart';
import 'package:tarefando/models/task.dart';

class TaskItem extends StatelessWidget {
  const TaskItem({
    super.key,
    required this.task,
    required this.onPressed,
    required this.label,
    required this.onDelete,
  });

  final Task task;
  final VoidCallback onPressed;
  final String label;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.description),
      title: Text(task.title, style: const TextStyle(fontSize: 20)),
      shape: const Border(
        bottom: BorderSide(color: Colors.black, width: 1),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: Text(label),
          ),
          SizedBox(width: 8),
          FilledButton(
            onPressed: onDelete,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
  }
}