import 'package:marketku/core/error/exception.dart';
import 'package:marketku/core/error/failure.dart';
import 'package:marketku/core/error/result.dart';
import 'package:marketku/features/auth/data/datasources/products_remote_data_source.dart';
import 'package:marketku/features/products/data/models/product_dto.dart';
import 'package:marketku/features/products/domain/entites/product.dart';
import 'package:marketku/features/products/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductsRemoteDataSource remote;
  ProductRepositoryImpl(this.remote);

  @override
  Future<Result<List<Product>>> getProducts({int limit = 10}) async {
    try {
      final list = await remote.getProducts(limit: limit);
      return Result.success(list.map((e) => e.toEntity()).toList());
    } on ServerException catch (e) {
      return Result.failure(Failure.server(e.message));
    } catch (_) {
      return const Result.failure(Failure.network('Terjadi kesalahan jaringan'));
    }
  }
}