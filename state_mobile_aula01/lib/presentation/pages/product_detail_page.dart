import 'package:flutter/material.dart';

import '../viewmodels/favorite_viewmodel.dart';
import '../viewmodels/product_detail_viewmodel.dart';

class ProductDetailPage extends StatefulWidget {
  final int productId;
  final ProductDetailViewModel viewModel;
  final FavoriteViewModel favoriteViewModel;

  const ProductDetailPage({
    super.key,
    required this.productId,
    required this.viewModel,
    required this.favoriteViewModel,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadProduct(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes')),
      body: ValueListenableBuilder<ProductDetailState>(
        valueListenable: widget.viewModel,
        builder: (context, state, _) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.error!, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () {
                        widget.viewModel.loadProduct(widget.productId);
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Tentar novamente'),
                    ),
                  ],
                ),
              ),
            );
          }

          final product = state.product;
          if (product == null) {
            return const SizedBox.shrink();
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.network(
                    product.thumbnail,
                    height: 220,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const SizedBox(
                        height: 220,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    },
                    errorBuilder: (context, error, stack) =>
                        const Icon(Icons.broken_image, size: 100),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        product.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    ValueListenableBuilder<FavoriteState>(
                      valueListenable: widget.favoriteViewModel,
                      builder: (context, favoriteState, _) {
                        final isFavorite = favoriteState.contains(product.id);
                        return IconButton(
                          tooltip: isFavorite
                              ? 'Remover dos favoritos'
                              : 'Adicionar aos favoritos',
                          onPressed: () {
                            widget.favoriteViewModel.toggle(product.id);
                          },
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : null,
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'R\$ ${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 18, color: Colors.green),
                ),
                const SizedBox(height: 8),
                Text('Categoria: ${product.category}'),
                if (product.brand != null && product.brand!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text('Marca: ${product.brand}'),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    Text('${product.rating}'),
                    const SizedBox(width: 16),
                    Text('Estoque: ${product.stock}'),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Descrição',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(product.description),
              ],
            ),
          );
        },
      ),
    );
  }
}
