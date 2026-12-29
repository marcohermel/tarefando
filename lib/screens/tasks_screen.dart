import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../services/task_service.dart';
import '../widgets/task_insert.dart';
import '../widgets/task_list.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({
    super.key,
    required this.title,
    required this.taskService,
    required this.onLogout,
  });

  final String title;
  final TaskService taskService;
  final VoidCallback onLogout;

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  List<Task> _tasks = [];
  bool _loading = true;
  String? _error;

  TaskService get _taskService => widget.taskService;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    try {
      final tasks = await _taskService.getTasks();
      if (!mounted) return;
      setState(() {
        _tasks = tasks;
        _loading = false;
        _error = null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Não foi possível carregar as tarefas';
      });
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível salvar a alteração')),
      );
    }
    await _loadTasks();
  }

  void _addTask(String text) {
    _run(() => _taskService.addTask(text));
  }

  void _updateTask(Task updated) {
    _run(() => _taskService.updateTask(updated));
  }

  void _deleteTask(String id) {
    _run(() => _taskService.deleteTask(id));
  }

  Widget _buildTasks() {
    if (_loading) return const Center(child: CircularProgressIndicator());
    if (_error != null) return Center(child: Text(_error!));
    return TaskList(
      tasks: _tasks,
      onUpdate: _updateTask,
      onDelete: _deleteTask,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        actions: [
          TextButton.icon(
            onPressed: widget.onLogout,
            icon: const Icon(Icons.logout),
            label: const Text('Sair'),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskInsert(onAdd: _addTask),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Minhas Tarefas',
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: _buildTasks()),
        ],
      ),
    );
  }
}
