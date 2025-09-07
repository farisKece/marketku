import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:marketku/core/network/http_client.dart';
import 'package:marketku/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:marketku/features/auth/data/datasources/products_remote_data_source.dart';
import 'package:marketku/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:marketku/features/auth/domain/usecases/login_usecase.dart';
import 'package:marketku/features/auth/persentation/controller/auth_controller.dart';
import 'package:marketku/features/auth/persentation/pages/login_page.dart';
import 'package:marketku/features/products/data/repositories/product_repository_impl.dart';
import 'package:marketku/features/products/domain/usecases/get_products_use_case.dart';
import 'package:marketku/features/products/persentation/controlllers/product_controller.dart';
import 'package:marketku/features/products/persentation/pages/product_list_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final http = HttpClient();
    final authRemote = AuthRemoteDataSourceHttp(http);
    final productsRemote = ProductsRemoteDataSourceHttp(http);
    final authRepo = AuthRepositoryImpl(authRemote);
    final productRepo = ProductRepositoryImpl(productsRemote);

    final loginUseCase = LoginUsecase(authRepo);
    final getProductsUseCase = GetProductsUseCase(productRepo);

    Get.put(ProductController(getProductsUseCase));
    Get.put(AuthController(loginUseCase));
    return GetMaterialApp(
      title: 'FakeStore Clean HTTP',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => const LoginPage()),
        GetPage(name: '/products', page: () => const ProductListPage()),
      ],
    );
  }
}
