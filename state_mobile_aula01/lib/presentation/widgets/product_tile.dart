import 'package:flutter/material.dart';

import '../../domain/entities/product.dart';
import '../viewmodels/favorite_viewmodel.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  final ValueNotifier<FavoriteState> favoriteListenable;
  final VoidCallback onFavoritePressed;
  final VoidCallback onTap;

  const ProductTile({
    super.key,
    required this.product,
    required this.favoriteListenable,
    required this.onFavoritePressed,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        product.thumbnail,
        width: 48,
        height: 48,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stack) => const Icon(Icons.broken_image),
      ),
      title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text('R\$ ${product.price.toStringAsFixed(2)}'),
      trailing: ValueListenableBuilder<FavoriteState>(
        valueListenable: favoriteListenable,
        builder: (context, favoriteState, _) {
          final isFavorite = favoriteState.contains(product.id);
          return IconButton(
            tooltip: isFavorite
                ? 'Remover dos favoritos'
                : 'Adicionar aos favoritos',
            onPressed: onFavoritePressed,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null,
            ),
          );
        },
      ),
      onTap: onTap,
    );
  }
}
