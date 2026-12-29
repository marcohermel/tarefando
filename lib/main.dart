import 'package:material_ui/material_ui.dart';

import 'models/task.dart';
import 'repositories/http_task_repository.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'services/auth_service.dart';
import 'services/task_service.dart';
import 'widgets/task_insert.dart';
import 'widgets/task_list.dart';

void main() {
  final authService = AuthService();
  authService.login(email: 'teste@teste.com', password: '123');
  runApp(
    MyApp(
      authService: authService,
      taskService: TaskService(HttpTaskRepository()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.authService,
    required this.taskService,
  });

  final AuthService authService;
  final TaskService taskService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.green),
      home: authService.currentUser != null ? _buildTasks() : _buildLogin(),
    );
  }

  Widget _buildLogin() {
    return Builder(
      builder: (context) => LoginScreen(
        authService: authService,
        onLoggedIn: () => _openTasks(context),
        onSignupTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (signupContext) => SignupScreen(
              authService: authService,
              onSignedUp: () => _openTasks(signupContext),
              onLoginTap: () => Navigator.of(signupContext).pop(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTasks() {
    return Builder(
      builder: (context) => MyHomePage(
        title: 'Olá, ${authService.currentUser?.name ?? 'Usuário'}',
        taskService: taskService,
        onLogout: () => _logout(context),
      ),
    );
  }

  void _openTasks(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => _buildTasks()),
      (_) => false,
    );
  }

  void _logout(BuildContext context) {
    authService.logout();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => _buildLogin()),
      (_) => false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
    required this.title,
    required this.taskService,
    required this.onLogout,
  });

  final String title;
  final TaskService taskService;
  final VoidCallback onLogout;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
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

  int get _nextId =>
      _tasks.fold(0, (maxId, task) => task.id > maxId ? task.id : maxId) + 1;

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
    _run(
      () => _taskService.addTask(
        Task(id: _nextId, title: text, isCompleted: false),
      ),
    );
  }

  void _updateTask(Task updated) {
    _run(() => _taskService.updateTask(updated));
  }

  void _deleteTask(int id) {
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
