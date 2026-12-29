import 'dart:convert';

import 'package:http/http.dart' as http;

import 'task_repository.dart';

class HttpTaskRepository implements TaskRepository {
  HttpTaskRepository({
    this.baseUrl = 'https://tarefando-88cc7-default-rtdb.firebaseio.com',
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  Uri _uri(String path) => Uri.parse('$baseUrl/$path.json');

  @override
  Future<String> getTasks() async {
    final response = await _client.get(_uri('tasks'));
    _checkResponse(response);
    return response.body;
  }

  @override
  Future<void> addTask(int id, Map<String, dynamic> data) async {
    final response = await _client.put(
      _uri('tasks/$id'),
      body: jsonEncode(data),
    );
    _checkResponse(response);
  }

  @override
  Future<void> updateTask(int id, Map<String, dynamic> data) async {
    final response = await _client.patch(
      _uri('tasks/$id'),
      body: jsonEncode(data),
    );
    _checkResponse(response);
  }

  @override
  Future<void> deleteTask(int id) async {
    final response = await _client.delete(_uri('tasks/$id'));
    _checkResponse(response);
  }

  void _checkResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'Erro ${response.statusCode}: ${response.body}',
        response.request?.url,
      );
    }
  }
}
