import '../../domain/entities/auth_user.dart';
import 'session_storage.dart';

class SessionManager {
  final SessionStorage storage;
  AuthUser? currentUser;

  SessionManager(this.storage);

  bool get isAuthenticated => currentUser != null;

  Future<void> loadSession() async {
    final session = await storage.getSession();

    if (session == null) {
      currentUser = null;
      return;
    }

    currentUser = AuthUser(
      id: session['id'] as int,
      username: session['username'] as String,
      firstName: session['firstName'] as String,
      accessToken: session['accessToken'] as String,
    );
  }

  Future<void> setUser(AuthUser user) async {
    currentUser = user;
    await storage.saveSession(
      userId: user.id,
      username: user.username,
      firstName: user.firstName,
      accessToken: user.accessToken,
    );
  }

  Future<void> logout() async {
    currentUser = null;
    await storage.clearSession();
  }
}
