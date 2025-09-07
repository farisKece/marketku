import 'dart:convert';

import 'package:marketku/core/error/exception.dart';
import 'package:marketku/core/network/http_client.dart';
import 'package:marketku/features/products/data/models/product_dto.dart';

abstract class ProductsRemoteDataSource {
  Future<List<ProductDto>> getProducts({int limit = 10});
}

class ProductsRemoteDataSourceHttp implements ProductsRemoteDataSource {
  final HttpClient client;
  ProductsRemoteDataSourceHttp(this.client);
  @override
  Future<List<ProductDto>> getProducts({int limit = 10}) async {
    final res = await client.get('/products', query: {'limit': limit});
    if (res.statusCode == 200) {
      final list = (jsonDecode(res.body) as List).cast<Map<String, dynamic>>();
      return list.map(ProductDto.fromJson).toList();
    }
    throw ServerException('Gagal memuat produk (${res.statusCode})');
  }
}
