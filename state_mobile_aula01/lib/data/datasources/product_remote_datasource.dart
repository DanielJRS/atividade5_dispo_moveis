import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/api_config.dart';
import '../../core/api_exception.dart';
import '../models/product_model.dart';

class ProductRemoteDataSource {
  final http.Client client;

  ProductRemoteDataSource(this.client);

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await client
          .get(ApiConfig.uri(ApiConfig.productsPath))
          .timeout(ApiConfig.requestTimeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is! Map<String, dynamic> || data['products'] is! List) {
          throw const FormatException('Resposta de produtos inválida');
        }
        final products = data['products'] as List<dynamic>;
        return products
            .whereType<Map<String, dynamic>>()
            .map(ProductModel.fromJson)
            .toList();
      }

      throw const ApiException('Falha ao carregar produtos.');
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Tempo de conexão esgotado. Verifique sua internet.',
      );
    } on FormatException {
      throw const ApiException('Resposta inesperada do servidor.');
    } on http.ClientException {
      throw const ApiException('Falha de rede. Verifique sua conexão.');
    } catch (_) {
      throw const ApiException('Não foi possível carregar os produtos.');
    }
  }

  Future<ProductModel> getProductById(int id) async {
    try {
      final response = await client
          .get(ApiConfig.uri('${ApiConfig.productsPath}/$id'))
          .timeout(ApiConfig.requestTimeout);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data is! Map<String, dynamic>) {
          throw const FormatException('Resposta de produto inválida');
        }
        return ProductModel.fromJson(data);
      }

      throw const ApiException('Falha ao carregar produto.');
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Tempo de conexão esgotado. Verifique sua internet.',
      );
    } on FormatException {
      throw const ApiException('Resposta inesperada do servidor.');
    } on http.ClientException {
      throw const ApiException('Falha de rede. Verifique sua conexão.');
    } catch (_) {
      throw const ApiException('Não foi possível carregar o produto.');
    }
  }
}
