import 'package:flutter/foundation.dart';

import '../../data/datasources/session_manager.dart';
import '../../domain/repositories/auth_repository.dart';

class LoginState {
  final bool isLoading;
  final String? error;

  const LoginState({this.isLoading = false, this.error});
}

class LoginViewModel extends ValueNotifier<LoginState> {
  final AuthRepository repository;
  final SessionManager sessionManager;

  LoginViewModel({required this.repository, required this.sessionManager})
    : super(const LoginState());

  Future<bool> login({
    required String username,
    required String password,
  }) async {
    value = const LoginState(isLoading: true);

    try {
      final user = await repository.login(
        username: username,
        password: password,
      );
      await sessionManager.setUser(user);
      value = const LoginState();
      return true;
    } catch (error) {
      value = LoginState(error: _friendlyError(error));
      return false;
    }
  }

  String _friendlyError(Object error) {
    final message = error.toString().replaceFirst('Exception: ', '');
    return message.isEmpty ? 'Não foi possível entrar.' : message;
  }

  void reset() {
    value = const LoginState();
  }
}
