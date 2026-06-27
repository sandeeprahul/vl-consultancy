import 'package:get/get.dart';

import '../modules/admin_dashboard/controllers/admin_dashboard_controller.dart';
import '../modules/admin_dashboard/views/admin_dashboard_view.dart';
import '../modules/ca_dashboard/controllers/ca_dashboard_controller.dart';
import '../modules/ca_dashboard/views/ca_dashboard_view.dart';
import '../modules/client_dashboard/controllers/client_dashboard_controller.dart';
import '../modules/client_dashboard/views/client_dashboard_view.dart';
import '../modules/login/controllers/login_controller.dart';
import '../modules/login/views/login_view.dart';
import '../modules/registration/controllers/registration_controller.dart';
import '../modules/registration/views/registration_view.dart';
import '../modules/role_selector/role_selector_view.dart';
import '../modules/ticket_detail/controllers/ticket_detail_controller.dart';
import '../modules/ticket_detail/views/ticket_detail_view.dart';

abstract class AppRoutes {
  static const LOGIN = '/login';
  static const ROLE_SELECTOR = '/select';
  static const ADMIN_DASHBOARD = '/admin-dashboard';
  static const CA_DASHBOARD = '/ca-dashboard';
  static const CLIENT_DASHBOARD = '/client-dashboard';
  static const REGISTRATION = '/registration';
  static const TICKET_DETAIL = '/ticket-detail';
}

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LoginController())),
    ),
    GetPage(
      name: AppRoutes.ROLE_SELECTOR,
      page: () => const RoleSelectorView(),
    ),
    GetPage(
      name: AppRoutes.ADMIN_DASHBOARD,
      page: () => const AdminDashboardView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => AdminDashboardController())),
    ),
    GetPage(
      name: AppRoutes.CA_DASHBOARD,
      page: () => const CaDashboardView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => CaDashboardController())),
    ),
    GetPage(
      name: AppRoutes.CLIENT_DASHBOARD,
      page: () => const ClientDashboardView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => ClientDashboardController())),
    ),
    GetPage(
      name: AppRoutes.REGISTRATION,
      page: () => const RegistrationView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => RegistrationController())),
    ),
    GetPage(
      name: AppRoutes.TICKET_DETAIL,
      page: () => const TicketDetailView(),
      binding: BindingsBuilder(() => Get.lazyPut(() => TicketDetailController())),
    ),
  ];
}