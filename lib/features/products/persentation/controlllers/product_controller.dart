import 'package:get/get.dart';
import 'package:marketku/core/error/failure.dart';
import 'package:marketku/core/error/result.dart';
import 'package:marketku/core/persentation/ui_state.dart';
import 'package:marketku/features/products/domain/entites/product.dart';
import 'package:marketku/features/products/domain/usecases/get_products_use_case.dart';

class ProductController extends GetxController {
  final GetProductsUseCase getProductsUseCase;
  ProductController(this.getProductsUseCase);
  final state = const UiState<List<Product>>.initial().obs;

  Future<void> fetchProducts() async {
    state.value = const UiState.loading();
    final res = await getProductsUseCase();
    res.when(
      success: (items) => state.value = UiState.success(items),
      failure: (f) => state.value = UiState.error(
        f.when(network: (m) => m, server: (m) => m, auth: (m) => m),
      ),
    );
  }
}
