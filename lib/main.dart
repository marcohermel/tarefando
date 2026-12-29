import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';

import 'firebase_options.dart';
import 'repositories/http_task_repository.dart';
import 'routes.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/tasks_screen.dart';
import 'services/auth_service.dart';
import 'services/task_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final authService = AuthService();
  await authService.ready();
  runApp(
    MyApp(
      authService: authService,
      taskService: TaskService(HttpTaskRepository(authService: authService)),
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
      routes: {
        AppRoutes.home: (context) =>
            authService.currentUser != null ? _tasks(context) : _login(context),
        AppRoutes.login: _login,
        AppRoutes.signup: _signup,
        AppRoutes.tasks: _tasks,
      },
    );
  }

  Widget _login(BuildContext context) => LoginScreen(
    authService: authService,
    onLoggedIn: () => _resetTo(context, AppRoutes.tasks),
    onSignupTap: () => Navigator.of(context).pushNamed(AppRoutes.signup),
  );

  Widget _signup(BuildContext context) => SignupScreen(
    authService: authService,
    onSignedUp: () => _resetTo(context, AppRoutes.tasks),
    onLoginTap: () => Navigator.of(context).pop(),
  );

  Widget _tasks(BuildContext context) => TasksScreen(
    title: 'Olá, ${authService.currentUser?.name ?? 'Usuário'}',
    taskService: taskService,
    onLogout: () => _logout(context),
  );

  void _resetTo(BuildContext context, String route) {
    Navigator.of(context).pushNamedAndRemoveUntil(route, (_) => false);
  }

  Future<void> _logout(BuildContext context) async {
    await authService.logout();
    if (!context.mounted) return;
    _resetTo(context, AppRoutes.login);
  }
}
