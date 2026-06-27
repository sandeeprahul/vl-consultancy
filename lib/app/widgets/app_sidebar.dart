import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/session_controller.dart';
import '../routes/app_routes.dart';

class _NavItem {
  final IconData icon;
  final String label;
  final String route;
  const _NavItem(this.icon, this.label, this.route);
}

class AppSidebar extends StatelessWidget {
  final String activeRoute;

  const AppSidebar({super.key, required this.activeRoute});

  static const _adminNav = [
    _NavItem(Icons.dashboard_outlined, 'Dashboard', AppRoutes.ADMIN_DASHBOARD),
    _NavItem(Icons.confirmation_number_outlined, 'Ticket Management', AppRoutes.ADMIN_DASHBOARD),
    _NavItem(Icons.people_outline, 'Client Management', AppRoutes.ADMIN_DASHBOARD),
    _NavItem(Icons.manage_accounts_outlined, 'User Management', AppRoutes.ADMIN_DASHBOARD),
    _NavItem(Icons.payments_outlined, 'Revenue', AppRoutes.ADMIN_DASHBOARD),
    _NavItem(Icons.bar_chart_outlined, 'Reports', AppRoutes.ADMIN_DASHBOARD),
    _NavItem(Icons.settings_outlined, 'Settings', AppRoutes.ADMIN_DASHBOARD),
  ];

  static const _caNav = [
    _NavItem(Icons.dashboard_outlined, 'Dashboard', AppRoutes.CA_DASHBOARD),
    _NavItem(Icons.receipt_long_outlined, 'My Tickets', AppRoutes.TICKET_DETAIL),
    _NavItem(Icons.folder_outlined, 'Documents', AppRoutes.CA_DASHBOARD),
    _NavItem(Icons.verified_user_outlined, 'Compliance', AppRoutes.CA_DASHBOARD),
    _NavItem(Icons.settings_outlined, 'Settings', AppRoutes.CA_DASHBOARD),
  ];

  static const _clientNav = [
    _NavItem(Icons.dashboard_outlined, 'Dashboard', AppRoutes.CLIENT_DASHBOARD),
    _NavItem(Icons.receipt_long_outlined, 'Tax Returns', AppRoutes.TICKET_DETAIL),
    _NavItem(Icons.upload_file_outlined, 'Documents', AppRoutes.CLIENT_DASHBOARD),
    _NavItem(Icons.payment_outlined, 'Payments', AppRoutes.CLIENT_DASHBOARD),
    _NavItem(Icons.verified_user_outlined, 'Compliance', AppRoutes.CLIENT_DASHBOARD),
    _NavItem(Icons.settings_outlined, 'Settings', AppRoutes.CLIENT_DASHBOARD),
  ];

  @override
  Widget build(BuildContext context) {
    final session = Get.find<SessionController>();

    List<_NavItem> navItems;
    bool showFileNew = false;
    switch (session.role.value) {
      case UserRole.admin:
        navItems = _adminNav;
        break;
      case UserRole.ca:
        navItems = _caNav;
        showFileNew = true;
        break;
      case UserRole.client:
        navItems = _clientNav;
        showFileNew = true;
        break;
      default:
        navItems = _adminNav;
    }

    return Container(
      width: 192,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.account_balance, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('VL TaxFlow',
                          style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 13)),
                      Text('Enterprise Tax Mgmt',
                          style: GoogleFonts.inter(fontSize: 9, color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          ...navItems.map((item) => _navItem(item.icon, item.label, item.route)),
          const Spacer(),
          if (showFileNew)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A1A2E),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {},
                  icon: const Icon(Icons.add_circle_outline, color: Colors.white, size: 16),
                  label: Text('File New Return',
                      style: GoogleFonts.inter(color: Colors.white, fontSize: 12)),
                ),
              ),
            ),
          const SizedBox(height: 4),
          _navItem(Icons.headset_mic_outlined, 'Support', activeRoute),
          _logoutItem(session),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, String route) {
    final isActive = activeRoute == route;
    return InkWell(
      onTap: () => Get.offAllNamed(route),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFEEF2FF) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Icon(icon,
                size: 18,
                color: isActive ? const Color(0xFF0056D2) : Colors.grey.shade600),
            const SizedBox(width: 10),
            Expanded(
              child: Text(label,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    color: isActive ? const Color(0xFF0056D2) : Colors.grey.shade700,
                  )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _logoutItem(SessionController session) {
    return InkWell(
      onTap: () => session.logout(),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Icon(Icons.logout, size: 18, color: Colors.red.shade400),
            const SizedBox(width: 10),
            Text('Logout',
                style: GoogleFonts.inter(
                    fontSize: 12, color: Colors.red.shade400, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}
