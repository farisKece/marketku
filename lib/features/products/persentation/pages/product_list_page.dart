import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marketku/core/persentation/ui_state.dart';
import 'package:marketku/features/products/persentation/controlllers/product_controller.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProductController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Obx(
        () => c.state.value.when(
          initial: () => const Center(child: Text('Ready')),
          loading: () => const Center(child: CircularProgressIndicator()),
          success: (items) => ListView.separated(
            itemCount: items.length,
            itemBuilder: (_, i) => ListTile(
              title: Text(items[i].title),
              trailing: Text('\$${items[i].price}'),
            ),
            separatorBuilder: (_, __) => const Divider(height: 1),
          ),
          error: (msg) => Center(
            child: Text(msg, style: const TextStyle(color: Colors.red)),
          ),
        ),
      ),
    );
  }
}
