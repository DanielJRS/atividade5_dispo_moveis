import 'package:flutter/material.dart';

import '../viewmodels/favorite_viewmodel.dart';
import '../viewmodels/login_viewmodel.dart';
import '../viewmodels/product_detail_viewmodel.dart';
import '../viewmodels/product_viewmodel.dart';
import '../viewmodels/session_viewmodel.dart';
import 'login_page.dart';
import 'product_list_page.dart';

class SessionGate extends StatefulWidget {
  final SessionViewModel sessionViewModel;
  final LoginViewModel loginViewModel;
  final ProductViewModel productViewModel;
  final ProductDetailViewModel productDetailViewModel;
  final FavoriteViewModel favoriteViewModel;

  const SessionGate({
    super.key,
    required this.sessionViewModel,
    required this.loginViewModel,
    required this.productViewModel,
    required this.productDetailViewModel,
    required this.favoriteViewModel,
  });

  @override
  State<SessionGate> createState() => _SessionGateState();
}

class _SessionGateState extends State<SessionGate> {
  @override
  void initState() {
    super.initState();
    widget.sessionViewModel.loadSession();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<SessionState>(
      valueListenable: widget.sessionViewModel,
      builder: (context, state, _) {
        if (state.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (!state.isAuthenticated) {
          return LoginPage(
            viewModel: widget.loginViewModel,
            onLoggedIn: () {
              widget.sessionViewModel.value = const SessionState(
                isAuthenticated: true,
              );
            },
          );
        }

        return ProductListPage(
          viewModel: widget.productViewModel,
          detailViewModel: widget.productDetailViewModel,
          favoriteViewModel: widget.favoriteViewModel,
          sessionManager: widget.sessionViewModel.sessionManager,
          onLogout: () async {
            await widget.sessionViewModel.logout();
            widget.loginViewModel.reset();
            widget.productViewModel.reset();
            widget.productDetailViewModel.reset();
            widget.favoriteViewModel.reset();
          },
        );
      },
    );
  }
}
