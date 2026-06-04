import 'package:flutter/foundation.dart';

class FavoriteState {
  final Set<int> productIds;

  const FavoriteState({this.productIds = const {}});

  bool contains(int productId) => productIds.contains(productId);
}

class FavoriteViewModel extends ValueNotifier<FavoriteState> {
  FavoriteViewModel() : super(const FavoriteState());

  bool isFavorite(int productId) => value.contains(productId);

  void toggle(int productId) {
    final updatedIds = Set<int>.from(value.productIds);
    if (!updatedIds.add(productId)) {
      updatedIds.remove(productId);
    }
    value = FavoriteState(productIds: updatedIds);
  }

  void reset() {
    value = const FavoriteState();
  }
}
