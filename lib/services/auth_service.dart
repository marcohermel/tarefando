import '../models/user.dart';

class AuthService {
  final List<User> _users = [
    User(name: 'teste', email: 'teste@teste.com', password: '123'),
  ];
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

  bool login({required String email, required String password}) {
    for (final user in _users) {
      if (user.email == email && user.password == password) {
        _currentUser = user;
        return true;
      }
    }
    return false;
  }

  void logout() {
    _currentUser = null;
  }
}
