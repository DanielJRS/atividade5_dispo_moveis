import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/product.dart';

class ProductNotifier extends StateNotifier<List<Product>> {
  ProductNotifier()
      : super([
          Product(name: 'Notebook', price: 3500),
          Product(name: 'Mouse', price: 120),
          Product(name: 'Teclado', price: 250),
          Product(name: 'Monitor', price: 900),
        ]);

  void toggleFavorite(int index) {
    state[index].favorite = !state[index].favorite;
    state = [...state];
  }
}

final productProvider =
    StateNotifierProvider<ProductNotifier, List<Product>>((ref) {
  return ProductNotifier();
});