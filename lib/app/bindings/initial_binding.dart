import 'package:get/get.dart';

import '../data/app_data_service.dart';
import '../data/auth_service.dart';
import '../data/session_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<AppDataService>(AppDataService(), permanent: true);
    Get.put<AuthService>(AuthService(), permanent: true);
    Get.put<SessionController>(SessionController(), permanent: true);
  }
}