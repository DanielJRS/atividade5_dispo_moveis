import 'package:flutter/foundation.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductState {
  final bool isLoading;
  final List<Product> products;
  final String? error;

  const ProductState({
    this.isLoading = false,
    this.products = const [],
    this.error,
  });
}

class ProductViewModel extends ValueNotifier<ProductState> {
  final ProductRepository repository;

  ProductViewModel(this.repository) : super(const ProductState());

  Future<void> loadProducts() async {
    value = const ProductState(isLoading: true);

    try {
      final products = await repository.getProducts();
      value = ProductState(products: products);
    } catch (error) {
      value = ProductState(error: _friendlyError(error));
    }
  }

  String _friendlyError(Object error) {
    final message = error.toString().replaceFirst('Exception: ', '');
    return message.isEmpty ? 'Não foi possível carregar os produtos.' : message;
  }

  void reset() {
    value = const ProductState();
  }
}
