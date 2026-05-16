import 'package:shared_preferences/shared_preferences.dart';

class SessionStorage {
  static const _tokenKey = 'accessToken';
  static const _firstNameKey = 'firstName';
  static const _usernameKey = 'username';
  static const _userIdKey = 'userId';

  Future<void> saveSession({
    required int userId,
    required String username,
    required String firstName,
    required String accessToken,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setInt(_userIdKey, userId);
    await preferences.setString(_usernameKey, username);
    await preferences.setString(_firstNameKey, firstName);
    await preferences.setString(_tokenKey, accessToken);
  }

  Future<Map<String, Object?>?> getSession() async {
    final preferences = await SharedPreferences.getInstance();
    final token = preferences.getString(_tokenKey);

    if (token == null || token.isEmpty) {
      return null;
    }

    return {
      'id': preferences.getInt(_userIdKey) ?? 0,
      'username': preferences.getString(_usernameKey) ?? '',
      'firstName': preferences.getString(_firstNameKey) ?? 'Usuário',
      'accessToken': token,
    };
  }

  Future<void> clearSession() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_userIdKey);
    await preferences.remove(_usernameKey);
    await preferences.remove(_firstNameKey);
    await preferences.remove(_tokenKey);
  }
}
