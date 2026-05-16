import 'package:flutter/foundation.dart';

import '../../data/datasources/session_manager.dart';

class SessionState {
  final bool isLoading;
  final bool isAuthenticated;

  const SessionState({this.isLoading = false, this.isAuthenticated = false});
}

class SessionViewModel extends ValueNotifier<SessionState> {
  final SessionManager sessionManager;

  SessionViewModel(this.sessionManager) : super(const SessionState());

  Future<void> loadSession() async {
    value = const SessionState(isLoading: true);
    await sessionManager.loadSession();
    value = SessionState(isAuthenticated: sessionManager.isAuthenticated);
  }

  Future<void> logout() async {
    await sessionManager.logout();
    value = const SessionState();
  }
}
