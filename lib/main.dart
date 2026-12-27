import 'package:material_ui/material_ui.dart';

import 'models/task.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'services/auth_service.dart';
import 'widgets/task_insert.dart';
import 'widgets/task_list.dart';

void main() {
  final authService = AuthService();
  authService.login(email: 'teste@teste.com', password: '123');
  runApp(MyApp(authService: authService));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.authService});

  final AuthService authService;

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
  const MyHomePage({super.key, required this.title, required this.onLogout});

  final String title;
  final VoidCallback onLogout;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Task> _tasks = [];
  int _nextId = 1;

  void _addTask(String text) {
    setState(() {
      _tasks.add(Task(id: _nextId++, title: text, isCompleted: false));
    });
  }

  void _updateTask(Task updated) {
    setState(() {
      final index = _tasks.indexWhere((t) => t.id == updated.id);
      if (index != -1) _tasks[index] = updated;
    });
  }

  void _deleteTask(int id) {
    setState(() {
      _tasks.removeWhere((t) => t.id == id);
    });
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
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: TaskList(
              tasks: _tasks,
              onUpdate: _updateTask,
              onDelete: _deleteTask,
            ),
          ),
        ],
      ),
    );
  }
}
