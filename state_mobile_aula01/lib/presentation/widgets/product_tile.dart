import 'package:flutter/material.dart';

import '../../domain/entities/product.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductTile({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(
        product.thumbnail,
        width: 48,
        height: 48,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stack) => const Icon(Icons.broken_image),
      ),
      title: Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text('R\$ ${product.price.toStringAsFixed(2)}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
