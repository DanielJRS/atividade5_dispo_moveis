import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mobile_arquitetura_01/data/datasources/session_manager.dart';
import 'package:mobile_arquitetura_01/data/datasources/session_storage.dart';
import 'package:mobile_arquitetura_01/domain/entities/auth_user.dart';
import 'package:mobile_arquitetura_01/domain/entities/product.dart';
import 'package:mobile_arquitetura_01/domain/repositories/auth_repository.dart';
import 'package:mobile_arquitetura_01/domain/repositories/product_repository.dart';
import 'package:mobile_arquitetura_01/main.dart';
import 'package:mobile_arquitetura_01/presentation/viewmodels/favorite_viewmodel.dart';
import 'package:mobile_arquitetura_01/presentation/viewmodels/login_viewmodel.dart';
import 'package:mobile_arquitetura_01/presentation/viewmodels/product_detail_viewmodel.dart';
import 'package:mobile_arquitetura_01/presentation/viewmodels/product_viewmodel.dart';

void main() {
  testWidgets('mostra a tela de login sem sessao salva', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final sessionManager = SessionManager(SessionStorage());
    final productRepository = _FakeProductRepository();

    await tester.pumpWidget(
      MyApp(
        sessionManager: sessionManager,
        loginViewModel: LoginViewModel(
          repository: _FakeAuthRepository(),
          sessionManager: sessionManager,
        ),
        productViewModel: ProductViewModel(productRepository),
        productDetailViewModel: ProductDetailViewModel(productRepository),
        favoriteViewModel: FavoriteViewModel(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });
}

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<AuthUser> login({
    required String username,
    required String password,
  }) async {
    return AuthUser(
      id: 1,
      username: username,
      firstName: 'Emily',
      accessToken: 'token',
    );
  }
}

class _FakeProductRepository implements ProductRepository {
  @override
  Future<Product> getProductById(int id) async {
    return _product;
  }

  @override
  Future<List<Product>> getProducts() async {
    return [_product];
  }

  Product get _product => const Product(
    id: 1,
    title: 'Produto',
    description: 'Descricao',
    price: 10,
    thumbnail: '',
    category: 'categoria',
    brand: 'marca',
    rating: 4.5,
    stock: 10,
  );
}
