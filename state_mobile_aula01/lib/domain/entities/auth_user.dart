class AuthUser {
  final int id;
  final String username;
  final String firstName;
  final String accessToken;

  const AuthUser({
    required this.id,
    required this.username,
    required this.firstName,
    required this.accessToken,
  });
}
