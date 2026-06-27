import 'package:get/get.dart';

import '../modules/role_selector/role_selector_view.dart';
import '../routes/app_routes.dart';

enum UserRole { admin, ca, client }

class SessionController extends GetxController {
  final role = Rxn<UserRole>();
  final userId = ''.obs; // Added to track specific user ID
  final userName = ''.obs;
  final userSubtitle = ''.obs;
  final avatarUrl = ''.obs;

  void loginAs(UserRole selectedRole, {String? customId, String? name}) {
    role.value = selectedRole;
    switch (selectedRole) {
      case UserRole.admin:
        userId.value = 'admin';
        userName.value = 'Admin Portal';
        userSubtitle.value = 'SUPER ADMIN';
        avatarUrl.value = 'https://i.pravatar.cc/150?img=11';
        Get.offAllNamed(AppRoutes.ADMIN_DASHBOARD);
        break;
      case UserRole.ca:
        userId.value = customId ?? 'ca_001'; 
        userName.value = name ?? 'CA Anirudh Sharma';
        userSubtitle.value = 'Lead Associate';
        avatarUrl.value = 'https://i.pravatar.cc/150?u=${userId.value}';
        Get.offAllNamed(AppRoutes.CA_DASHBOARD);
        break;
      case UserRole.client:
        userId.value = customId ?? 'cl_001';
        userName.value = name ?? 'Arjun Mehta';
        userSubtitle.value = 'PREMIUM CLIENT';
        avatarUrl.value = 'https://i.pravatar.cc/150?u=${userId.value}';
        Get.offAllNamed(AppRoutes.CLIENT_DASHBOARD);
        break;
    }
  }

  void logout() {
    role.value = null;
    userName.value = '';
    userSubtitle.value = '';
    avatarUrl.value = '';
    Get.offAll(() => const RoleSelectorView());
  }

  bool get isAdmin => role.value == UserRole.admin;
  bool get isCA => role.value == UserRole.ca;
  bool get isClient => role.value == UserRole.client;
}
