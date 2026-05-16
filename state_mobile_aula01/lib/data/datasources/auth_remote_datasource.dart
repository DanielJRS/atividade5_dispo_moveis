import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/auth_user_model.dart';

class AuthRemoteDataSource {
  static const _loginUrl = 'https://dummyjson.com/auth/login';

  final http.Client client;

  AuthRemoteDataSource(this.client);

  Future<AuthUserModel> login({
    required String username,
    required String password,
  }) async {
    final response = await client.post(
      Uri.parse(_loginUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 200) {
      return AuthUserModel.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }

    if (response.statusCode == 400 || response.statusCode == 401) {
      throw Exception('Usuário ou senha inválidos');
    }

    throw Exception('Falha ao entrar. Tente novamente.');
  }
}
