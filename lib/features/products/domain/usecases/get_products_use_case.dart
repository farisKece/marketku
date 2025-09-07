import 'package:marketku/core/error/result.dart';
import 'package:marketku/features/products/domain/entites/product.dart';
import 'package:marketku/features/products/domain/repositories/product_repository.dart';

class GetProductsUseCase {
  final ProductRepository repo;
  GetProductsUseCase(this.repo);
  Future<Result<List<Product>>> call({int limit = 10}) => repo.getProducts(limit: limit);
}