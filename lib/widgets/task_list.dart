import 'package:material_ui/material_ui.dart';

class TaskList extends StatelessWidget {
  const TaskList({super.key, required this.tasks});

  final List<String> tasks;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: tasks
          .map(
            (task) => ListTile(
              leading: const Icon(Icons.description),
              title: Text(task, style: const TextStyle(fontSize: 20)),
              shape: const Border(
                bottom: BorderSide(color: Colors.black, width: 1),
              ),
            ),
          )
          .toList(),
    );
  }
}
