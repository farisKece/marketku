import 'package:get/get.dart';
import 'package:marketku/core/error/failure.dart';
import 'package:marketku/core/error/result.dart';
import 'package:marketku/core/persentation/ui_state.dart';
import 'package:marketku/features/auth/domain/entities/token.dart';
import 'package:marketku/features/auth/domain/usecases/login_usecase.dart';
import 'package:marketku/features/products/persentation/controlllers/product_controller.dart';

class AuthController extends GetxController {
  final LoginUsecase loginUsecase;
  AuthController(this.loginUsecase);

  final token = RxnString();
  final state = const UiState<Token>.initial().obs;

  Future<void> login(String u, String p) async {
    state.value = const UiState.loading();
    final res = await loginUsecase(u, p);
    res.when(
      success: (data) {
        token.value = data.token;
        state.value = UiState.success(data);
        Get.find<ProductController>();
      },
      failure: (failure) => state.value = UiState.error(
        failure.when(network: (m) => m, server: (m) => m, auth: (m) => m),
      ),
    );
  }
}
