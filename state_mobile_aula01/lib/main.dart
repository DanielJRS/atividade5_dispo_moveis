import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'data/datasources/auth_remote_datasource.dart';
import 'data/datasources/product_remote_datasource.dart';
import 'data/datasources/session_manager.dart';
import 'data/datasources/session_storage.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/product_repository_impl.dart';
import 'presentation/pages/session_gate.dart';
import 'presentation/viewmodels/favorite_viewmodel.dart';
import 'presentation/viewmodels/login_viewmodel.dart';
import 'presentation/viewmodels/product_detail_viewmodel.dart';
import 'presentation/viewmodels/product_viewmodel.dart';
import 'presentation/viewmodels/session_viewmodel.dart';

void main() {
  final client = http.Client();
  final sessionManager = SessionManager(SessionStorage());
  final authRepository = AuthRepositoryImpl(AuthRemoteDataSource(client));
  final productRepository = ProductRepositoryImpl(
    ProductRemoteDataSource(client),
  );

  runApp(
    MyApp(
      sessionManager: sessionManager,
      loginViewModel: LoginViewModel(
        repository: authRepository,
        sessionManager: sessionManager,
      ),
      productViewModel: ProductViewModel(productRepository),
      productDetailViewModel: ProductDetailViewModel(productRepository),
      favoriteViewModel: FavoriteViewModel(),
    ),
  );
}

class MyApp extends StatelessWidget {
  final SessionManager sessionManager;
  final LoginViewModel loginViewModel;
  final ProductViewModel productViewModel;
  final ProductDetailViewModel productDetailViewModel;
  final FavoriteViewModel favoriteViewModel;

  const MyApp({
    super.key,
    required this.sessionManager,
    required this.loginViewModel,
    required this.productViewModel,
    required this.productDetailViewModel,
    required this.favoriteViewModel,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produtos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: SessionGate(
        sessionViewModel: SessionViewModel(sessionManager),
        loginViewModel: loginViewModel,
        productViewModel: productViewModel,
        productDetailViewModel: productDetailViewModel,
        favoriteViewModel: favoriteViewModel,
      ),
    );
  }
}
