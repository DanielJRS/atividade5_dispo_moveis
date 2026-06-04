class ApiConfig {
  static const baseUrl = 'https://dummyjson.com';
  static const authLoginPath = '/auth/login';
  static const productsPath = '/products';
  static const requestTimeout = Duration(seconds: 10);

  static Uri uri(String path) => Uri.parse('$baseUrl$path');
}
