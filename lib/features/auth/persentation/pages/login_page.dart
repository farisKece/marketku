import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:marketku/core/persentation/ui_state.dart';
import 'package:marketku/features/auth/persentation/controller/auth_controller.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();
    final user = TextEditingController();
    final pass = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              key: const Key('username'),
              controller: user,
              decoration: InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 12),
            TextField(
              obscureText: true,
              controller: pass,
              decoration: InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 20),
            Obx(
              () => c.state.value.maybeWhen(
                orElse: () => ElevatedButton(
                  key: const Key('btnLogin'),
                  onPressed: () => c.login(user.text, pass.text),
                  child: const Text('Login'),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Obx(
              () => c.state.value.when(
                initial: () => const SizedBox.shrink(),
                loading: () => const SizedBox.shrink(),
                success: (_) => const Text(
                  'Login sukses',
                  style: TextStyle(color: Colors.green),
                ),
                error: (message) =>
                    Text(message, style: TextStyle(color: Colors.red)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
