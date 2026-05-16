import 'package:flutter/material.dart';

import '../../data/datasources/session_manager.dart';
import '../../domain/entities/product.dart';
import '../viewmodels/product_detail_viewmodel.dart';
import '../viewmodels/product_viewmodel.dart';
import '../widgets/product_tile.dart';
import 'product_detail_page.dart';

class ProductListPage extends StatefulWidget {
  final ProductViewModel viewModel;
  final ProductDetailViewModel detailViewModel;
  final SessionManager sessionManager;
  final Future<void> Function() onLogout;

  const ProductListPage({
    super.key,
    required this.viewModel,
    required this.detailViewModel,
    required this.sessionManager,
    required this.onLogout,
  });

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.loadProducts();
  }

  Future<void> _openDetail(Product product) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailPage(
          productId: product.id,
          viewModel: widget.detailViewModel,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final firstName = widget.sessionManager.currentUser?.firstName ?? 'Usuário';

    return Scaffold(
      appBar: AppBar(
        title: Text('Produtos - $firstName'),
        actions: [
          IconButton(
            tooltip: 'Sair',
            onPressed: () async {
              await widget.onLogout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ValueListenableBuilder<ProductState>(
        valueListenable: widget.viewModel,
        builder: (context, state, _) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.error != null) {
            return Center(child: Text(state.error!));
          }

          return RefreshIndicator(
            onRefresh: widget.viewModel.loadProducts,
            child: ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final product = state.products[index];
                return ProductTile(
                  product: product,
                  onTap: () => _openDetail(product),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
