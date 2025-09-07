import 'package:marketku/core/error/result.dart';
import 'package:marketku/features/products/domain/entites/product.dart';

abstract class ProductRepository {
  Future<Result<List<Product>>> getProducts({int limit = 10});
}