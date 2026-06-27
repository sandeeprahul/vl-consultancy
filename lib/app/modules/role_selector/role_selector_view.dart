import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/session_controller.dart';

class RoleSelectorView extends StatelessWidget {
  const RoleSelectorView({super.key});

  @override
  Widget build(BuildContext context) {
    final session = Get.find<SessionController>();
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A2E),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.account_balance, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('VL TaxFlow',
                        style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w800, color: const Color(0xFF1A1A2E))),
                    Text('Enterprise Tax Management Platform',
                        style: GoogleFonts.inter(fontSize: 13, color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 48),
            Text('Select your portal to continue',
                style: GoogleFonts.inter(fontSize: 16, color: Colors.grey.shade600)),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _portalCard(
                  icon: Icons.admin_panel_settings_outlined,
                  color: const Color(0xFF0056D2),
                  bg: const Color(0xFFE3F2FD),
                  title: 'Admin Portal',
                  subtitle: 'Enterprise overview,\nassignment & reports',
                  onTap: () => session.loginAs(UserRole.admin),
                ),
                const SizedBox(width: 24),
                _portalCard(
                  icon: Icons.work_outline,
                  color: const Color(0xFF2E7D32),
                  bg: const Color(0xFFE8F5E9),
                  title: 'CA / Expert Portal',
                  subtitle: 'Manage client cases\n& tax filings',
                  onTap: () => session.loginAs(UserRole.ca),
                ),
                const SizedBox(width: 24),
                _portalCard(
                  icon: Icons.person_outline,
                  color: Colors.purple,
                  bg: const Color(0xFFF3E5F5),
                  title: 'Client Portal',
                  subtitle: 'Track your ITR,\nupload documents',
                  onTap: () => session.loginAs(UserRole.client),
                ),
              ],
            ),
            const SizedBox(height: 48),
            Text('© 2024 VL TaxFlow Financial Services • Secure 256-bit AES Encryption',
                style: GoogleFonts.inter(fontSize: 11, color: Colors.grey.shade400)),
          ],
        ),
      ),
    );
  }

  Widget _portalCard({
    required IconData icon,
    required Color color,
    required Color bg,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 16, offset: const Offset(0, 4))],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(height: 20),
            Text(title,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(fontSize: 12, color: Colors.grey, height: 1.5)),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: Text('Enter', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
