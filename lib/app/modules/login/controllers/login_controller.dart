import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/app_data_service.dart';
import '../../../data/auth_service.dart';
import '../../../data/session_controller.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  final auth = Get.find<AuthService>();
  final session = Get.find<SessionController>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final isLoading = false.obs;

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Error', 'Please enter email and password');
      return;
    }

    isLoading.value = true;
    final credential = await auth.signIn(email, password);
    isLoading.value = false;

    if (credential != null && credential.user != null) {
      final dataService = Get.find<AppDataService>();
      
      if (email == 'admin@vlconsultancy2026.com') {
        session.loginAs(UserRole.admin);
      } else {
        // Robust check: Is this email registered as a CA?
        final ca = dataService.caUsers.firstWhereOrNull((u) => u.email == email);
        if (ca != null) {
          session.loginAs(UserRole.ca, customId: credential.user!.uid, name: ca.name);
        } else {
          // Otherwise, treat as a Client
          final client = dataService.clients.firstWhereOrNull((c) => c.email == email);
          session.loginAs(UserRole.client, customId: credential.user!.uid, name: client?.name);
        }
      }
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
