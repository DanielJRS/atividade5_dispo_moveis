import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ProductRemoteDataSource {
  static const _baseUrl = 'https://dummyjson.com/products';

  final http.Client client;

  ProductRemoteDataSource(this.client);

  Future<List<ProductModel>> getProducts() async {
    final response = await client.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final products = data['products'] as List<dynamic>;
      return products
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Falha ao carregar produtos');
  }

  Future<ProductModel> getProductById(int id) async {
    final response = await client.get(Uri.parse('$_baseUrl/$id'));

    if (response.statusCode == 200) {
      return ProductModel.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    }

    throw Exception('Falha ao carregar produto');
  }
}
