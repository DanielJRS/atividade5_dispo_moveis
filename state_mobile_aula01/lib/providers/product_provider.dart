import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductNotifier extends AsyncNotifier<List<Product>> {
  @override
  Future<List<Product>> build() => ProductService.fetchProducts();

  Future<void> addProduct(Product product) async {
    final newProduct = await ProductService.addProduct(product);
    state = AsyncData([...state.value!, newProduct]);
  }

  Future<void> updateProduct(Product product) async {
    await ProductService.updateProduct(product);
    state = AsyncData(
      state.value!.map((p) => p.id == product.id ? product : p).toList(),
    );
  }

  Future<void> deleteProduct(int id) async {
    await ProductService.deleteProduct(id);
    state = AsyncData(state.value!.where((p) => p.id != id).toList());
  }
}

final productProvider =
    AsyncNotifierProvider<ProductNotifier, List<Product>>(ProductNotifier.new);
