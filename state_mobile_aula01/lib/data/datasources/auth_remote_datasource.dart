import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/api_config.dart';
import '../../core/api_exception.dart';
import '../models/auth_user_model.dart';

class AuthRemoteDataSource {
  final http.Client client;

  AuthRemoteDataSource(this.client);

  Future<AuthUserModel> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await client
          .post(
            ApiConfig.uri(ApiConfig.authLoginPath),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'username': username, 'password': password}),
          )
          .timeout(ApiConfig.requestTimeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is! Map<String, dynamic>) {
          throw const FormatException('Resposta de login inválida');
        }
        return AuthUserModel.fromJson(data);
      }

      if (response.statusCode == 400 || response.statusCode == 401) {
        throw const ApiException('Usuário ou senha inválidos');
      }

      throw const ApiException('Falha ao entrar. Tente novamente.');
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Tempo de conexão esgotado. Verifique sua internet.',
      );
    } on FormatException {
      throw const ApiException('Resposta inesperada do servidor.');
    } on http.ClientException {
      throw const ApiException('Falha de rede. Verifique sua conexão.');
    } catch (_) {
      throw const ApiException('Não foi possível entrar. Tente novamente.');
    }
  }
}
