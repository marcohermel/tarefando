import '../models/user.dart';

class AuthService {
  final List<User> _users = [];
  User? _currentUser;

  User? get currentUser => _currentUser;

  void signUp({
    required String name,
    required String email,
    required String password,
  }) {
    final user = User(name: name, email: email, password: password);
    _users.add(user);
    _currentUser = user;
  }
}
