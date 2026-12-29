import 'dart:convert';

import 'package:http/http.dart' as http;

import '../services/auth_service.dart';
import 'task_repository.dart';

class HttpTaskRepository implements TaskRepository {
  HttpTaskRepository({
    required this._authService,
    this.baseUrl = 'https://tarefando-88cc7-default-rtdb.firebaseio.com',
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String baseUrl;
  final AuthService _authService;
  final http.Client _client;

  Future<Uri> _uri([String? taskId]) async {
    final session = await _authService.getSession();
    final path = ['tasks', session.userId, ?taskId].join('/');
    return Uri.parse('$baseUrl/$path.json')
        .replace(queryParameters: {'auth': session.idToken});
  }

  @override
  Future<String> getTasks() async {
    final response = await _client.get(await _uri());
    _checkResponse(response);
    return response.body;
  }

  @override
  Future<String> addTask(Map<String, dynamic> data) async {
    final response = await _client.post(await _uri(), body: jsonEncode(data));
    _checkResponse(response);
    return (jsonDecode(response.body) as Map<String, dynamic>)['name']
        as String;
  }

  @override
  Future<void> updateTask(String id, Map<String, dynamic> data) async {
    final response = await _client.patch(
      await _uri(id),
      body: jsonEncode(data),
    );
    _checkResponse(response);
  }

  @override
  Future<void> deleteTask(String id) async {
    final response = await _client.delete(await _uri(id));
    _checkResponse(response);
  }

  void _checkResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'Erro ${response.statusCode}: ${response.body}',
      );
    }
  }
}
