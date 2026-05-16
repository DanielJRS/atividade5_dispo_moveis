class AuthHeaders {
  static Map<String, String> bearer(String token) => {
    'Authorization': 'Bearer $token',
    'Content-Type': 'application/json',
  };
}
