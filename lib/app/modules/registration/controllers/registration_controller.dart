import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/app_data_service.dart';
import '../../../data/auth_service.dart';
import '../../../data/session_controller.dart';
import '../../../routes/app_routes.dart';

class RegistrationController extends GetxController {
  final auth = Get.find<AuthService>();
  final data = Get.find<AppDataService>();
  final session = Get.find<SessionController>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final panController = TextEditingController();
  
  final selectedReturnType = 'ITR-1'.obs;
  final isLoading = false.obs;

  final returnTypes = ['ITR-1', 'ITR-2', 'ITR-3', 'ITR-4', 'ITR-5', 'ITR-6', 'ITR-7'];

  Future<void> register() async {
    if (!_validate()) return;

    isLoading.value = true;
    final credential = await auth.signUp(
      emailController.text.trim(),
      passwordController.text.trim(),
    );
    
    if (credential != null && credential.user != null) {
      // 1. Create client profile in our data service
      final newClient = AppClient(
        id: credential.user!.uid,
        name: nameController.text.trim(),
        pan: panController.text.trim().toUpperCase(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
        avatarUrl: 'https://i.pravatar.cc/150?u=${credential.user!.uid}',
        returnType: selectedReturnType.value,
      );
      
      data.addClient(newClient);
      
      isLoading.value = false;
      
      // 2. Login and redirect
      session.loginAs(UserRole.client, customId: newClient.id, name: newClient.name);
    } else {
      isLoading.value = false;
    }
  }

  bool _validate() {
    if (nameController.text.isEmpty || 
        emailController.text.isEmpty || 
        passwordController.text.isEmpty ||
        panController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill in all required fields');
      return false;
    }
    if (panController.text.length != 10) {
      Get.snackbar('Error', 'Invalid PAN format');
      return false;
    }
    return true;
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    panController.dispose();
    super.onClose();
  }
}
