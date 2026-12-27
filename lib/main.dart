import 'package:material_ui/material_ui.dart';

import 'models/task.dart';
import 'screens/signup_screen.dart';
import 'services/auth_service.dart';
import 'widgets/task_insert.dart';
import 'widgets/task_list.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final AuthService _authService = AuthService();

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.green),
      home: Builder(
        builder: (context) => SignupScreen(
          authService: _authService,
          onSignedUp: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (_) => const MyHomePage(title: 'Tarefando'),
            ),
          ),
          // A tela de login chega na task 25.
          onLoginTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login ainda não disponível')),
          ),
        ),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final List<Task> _tasks = [
    Task(id: 1, title: 'task 1', isCompleted: false),
    Task(id: 2, title: 'task 2', isCompleted: false),
    Task(id: 3, title: 'task 3', isCompleted: false),
  ];
  int _nextId = 4;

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
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskInsert(onAdd: _addTask),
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
