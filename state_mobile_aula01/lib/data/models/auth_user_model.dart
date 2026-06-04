import '../../domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.id,
    required super.username,
    required super.firstName,
    required super.accessToken,
  });

  factory AuthUserModel.fromJson(Map<String, dynamic> json) {
    final accessToken =
        json['accessToken'] as String? ?? json['token'] as String? ?? '';
    if (accessToken.isEmpty) {
      throw const FormatException('Token ausente na resposta de login');
    }

    return AuthUserModel(
      id: json['id'] as int? ?? 0,
      username: json['username'] as String? ?? '',
      firstName: json['firstName'] as String? ?? '',
      accessToken: accessToken,
    );
  }
}
