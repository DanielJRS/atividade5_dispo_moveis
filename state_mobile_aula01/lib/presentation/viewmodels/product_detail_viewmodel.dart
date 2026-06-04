import 'package:flutter/foundation.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductDetailState {
  final bool isLoading;
  final Product? product;
  final String? error;

  const ProductDetailState({this.isLoading = false, this.product, this.error});
}

class ProductDetailViewModel extends ValueNotifier<ProductDetailState> {
  final ProductRepository repository;

  ProductDetailViewModel(this.repository) : super(const ProductDetailState());

  Future<void> loadProduct(int id) async {
    value = const ProductDetailState(isLoading: true);

    try {
      final product = await repository.getProductById(id);
      value = ProductDetailState(product: product);
    } catch (error) {
      final message = error.toString().replaceFirst('Exception: ', '');
      value = ProductDetailState(
        error: message.isEmpty
            ? 'Não foi possível carregar o produto.'
            : message,
      );
    }
  }

  void reset() {
    value = const ProductDetailState();
  }
}
