import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/app_data_service.dart';
import '../../../data/session_controller.dart';
import '../../../routes/app_routes.dart';
import '../../../widgets/app_sidebar.dart';
import '../controllers/client_dashboard_controller.dart';

class ClientDashboardView extends GetView<ClientDashboardController> {
  const ClientDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Row(
        children: [
          AppSidebar(activeRoute: AppRoutes.CLIENT_DASHBOARD),
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 5,
                          child: Column(
                            children: [
                              _buildWelcomeBanner(),
                              const SizedBox(height: 24),
                              _buildFilingTimeline(),
                              const SizedBox(height: 24),
                              _buildQuickActions(),
                            ],
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          flex: 3,
                          child: Column(
                            children: [
                              _buildStatusCards(),
                              const SizedBox(height: 16),
                              _buildPendingDocuments(),
                              const SizedBox(height: 16),
                              _buildCACard(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      height: 56,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(children: [
              Text('FY 2023-24', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
              const SizedBox(width: 6),
              const Icon(Icons.keyboard_arrow_down, size: 18),
            ]),
          ),
          const Spacer(),
          const Icon(Icons.notifications_outlined, size: 22, color: Colors.grey),
          const SizedBox(width: 16),
          const Icon(Icons.help_outline, size: 22, color: Colors.grey),
          const SizedBox(width: 16),
          Obx(() {
            final s = Get.find<SessionController>();
            return Row(children: [
              CircleAvatar(radius: 16, backgroundImage: NetworkImage(s.avatarUrl.value)),
              const SizedBox(width: 10),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.userName.value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
                  Text(s.userSubtitle.value, style: GoogleFonts.inter(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ]);
          }),
        ],
      ),
    );
  }

  Widget _buildWelcomeBanner() {
    return Obx(() {
      // triggers rebuild on any ticket change
      final _ = controller.data.tickets.length;
      final session = Get.find<SessionController>();
      final progress = controller.progressPercent;
      final pendingDocs = controller.pendingDocCount;
      return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Good morning, ${session.userName.value.split(' ').first}',
            style: GoogleFonts.inter(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            'Your ITR filing is currently $progress% complete. Status: ${controller.currentStatus}.'
            '${pendingDocs > 0 ? '\n$pendingDocs document(s) still pending upload.' : '\nAll documents received!'}',
            style: GoogleFonts.inter(color: Colors.white70, fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 20),
          Row(children: [
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.upload_file_outlined, size: 16, color: Colors.white),
              label: Text('Upload Documents', style: GoogleFonts.inter(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0056D2),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(width: 12),
            OutlinedButton(
              onPressed: () => Get.toNamed(AppRoutes.TICKET_DETAIL),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white54),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text('View Full Status', style: GoogleFonts.inter(color: Colors.white)),
            ),
          ]),
        ],
      ),
    );
    });
  }

  Widget _buildFilingTimeline() {
    return Obx(() {
      final _ = controller.data.tickets.length;
      final steps = controller.timelineSteps;
      final ticket = controller.myTicket;
      return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Filing Process Timeline', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3E0),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.orange.shade200),
                ),
                child: Text('TICKET: ${ticket?.ticketNumber ?? '—'}', style: GoogleFonts.inter(fontSize: 11, color: Colors.orange, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: steps.asMap().entries.map((e) {
              final step = e.value;
              final isLast = e.key == steps.length - 1;
              final isActive = step['status'] == 'active';
              final isDone = step['status'] == 'completed';
              return Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          _stepCircleFromString(step['status']!),
                          const SizedBox(height: 8),
                          Text(step['label']!,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                  fontSize: 11,
                                  fontWeight: isActive ? FontWeight.w700 : FontWeight.normal,
                                  color: isActive ? const Color(0xFF0056D2) : isDone ? Colors.black87 : Colors.grey)),
                        ],
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          height: 2,
                          margin: const EdgeInsets.only(bottom: 24),
                          color: isDone ? const Color(0xFF0056D2) : Colors.grey.shade200,
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
    });
  }

  Widget _stepCircleFromString(String status) {
    if (status == 'completed') {
      return Container(
        width: 28, height: 28,
        decoration: const BoxDecoration(color: Color(0xFF0056D2), shape: BoxShape.circle),
        child: const Icon(Icons.check, color: Colors.white, size: 16),
      );
    } else if (status == 'active') {
      return Container(
        width: 28, height: 28,
        decoration: BoxDecoration(border: Border.all(color: const Color(0xFF0056D2), width: 3), shape: BoxShape.circle),
        child: const Center(child: CircleAvatar(radius: 6, backgroundColor: Color(0xFF0056D2))),
      );
    } else {
      return Container(
        width: 28, height: 28,
        decoration: BoxDecoration(color: Colors.grey.shade200, shape: BoxShape.circle),
      );
    }
  }

  Widget _buildQuickActions() {
    return Obx(() {
      final ca = controller.myCA;
      return Row(children: [
        Expanded(child: _quickActionCard(Icons.credit_card_outlined, const Color(0xFF0056D2), const Color(0xFFE3F2FD), 'New ITR Request', 'Start a new filing process')),
        const SizedBox(width: 16),
        Expanded(child: _quickActionCard(Icons.cloud_upload_outlined, const Color(0xFF4CAF50), const Color(0xFFE8F5E9), 'Bulk Upload', 'Upload multiple tax docs')),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(ca?.avatarUrl ?? 'https://i.pravatar.cc/150?img=15', width: 56, height: 56, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('EXPERT CA ASSIGNED', style: GoogleFonts.inter(fontSize: 10, color: Colors.purple, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(ca?.name ?? 'Assigning Soon...', style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 14)),
                  Text(ca?.role ?? 'Tax Expert', style: GoogleFonts.inter(fontSize: 11, color: Colors.grey)),
                  const SizedBox(height: 8),
                  Row(children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.chat_outlined, size: 14),
                        label: Text('Message', style: GoogleFonts.inter(fontSize: 12)),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        child: Text('Schedule Call', style: GoogleFonts.inter(fontSize: 12)),
                      ),
                    ),
                  ]),
                ]),
              ),
            ]),
          ),
        ),
      ]);
    });
  }

  Widget _quickActionCard(IconData icon, Color color, Color bg, String title, String sub) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 12),
          Text(title, textAlign: TextAlign.center, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14)),
          const SizedBox(height: 4),
          Text(sub, textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildStatusCards() {
    return Obx(() {
      final _ = controller.data.tickets.length;
      return Column(children: [
        _statusCard(Icons.hourglass_top_outlined, Colors.orange, const Color(0xFFFFF3E0), 'Current Status', controller.currentStatus, true),
        const SizedBox(height: 12),
        _statusCard(Icons.supervised_user_circle_outlined, const Color(0xFF0056D2), const Color(0xFFE3F2FD), 'Assigned CA', controller.myCA?.name ?? 'Not yet assigned', false, trailing: const Icon(Icons.chat_outlined, color: Colors.grey, size: 20)),
        const SizedBox(height: 12),
        _statusCard(Icons.notifications_active_outlined, Colors.red, const Color(0xFFFFEBEE), 'Pending Docs', '${controller.pendingDocCount} document(s)', false, trailing: Icon(Icons.warning_amber, color: controller.pendingDocCount > 0 ? Colors.red : Colors.grey, size: 20)),
      ]);
    });
  }

  Widget _statusCard(IconData icon, Color color, Color bg, String label, String value, bool hasArrow, {Widget? trailing}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: GoogleFonts.inter(fontSize: 11, color: Colors.grey)),
            Text(value, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14)),
          ]),
        ),
        if (hasArrow) const Icon(Icons.chevron_right, color: Colors.grey),
        if (trailing != null) trailing,
      ]),
    );
  }

  Widget _buildPendingDocuments() {
    return Obx(() {
      final _ = controller.data.tickets.length;
      final docs = controller.myTicket?.documents ?? [];
      final pendingCount = docs.where((d) => d.status == 'PENDING').length;
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Documents', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: pendingCount > 0 ? Colors.red : const Color(0xFF4CAF50),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(pendingCount > 0 ? '$pendingCount PENDING' : 'ALL CLEAR',
                      style: GoogleFonts.inter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (docs.isEmpty)
              Text('No documents yet.', style: GoogleFonts.inter(color: Colors.grey, fontSize: 13))
            else
              ...docs.map((d) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: d.status == 'VERIFIED' ? Colors.grey.shade50
                      : d.status == 'REJECTED' ? const Color(0xFFFFEBEE)
                      : const Color(0xFFFFF5F5),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: d.status == 'VERIFIED' ? Colors.grey.shade200
                        : d.status == 'REJECTED' ? Colors.red.shade200
                        : Colors.orange.shade200),
                ),
                child: Row(children: [
                  Icon(
                    d.status == 'VERIFIED' ? Icons.check_circle
                        : d.status == 'REJECTED' ? Icons.cancel
                        : Icons.hourglass_top,
                    size: 18,
                    color: d.status == 'VERIFIED' ? const Color(0xFF4CAF50)
                        : d.status == 'REJECTED' ? Colors.red
                        : Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d.name, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 12)),
                      Text('${d.size} • ${d.uploadedDate}', style: GoogleFonts.inter(fontSize: 11, color: Colors.grey)),
                    ],
                  )),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: d.status == 'VERIFIED' ? const Color(0xFFE8F5E9)
                          : d.status == 'REJECTED' ? const Color(0xFFFFEBEE)
                          : const Color(0xFFFFF3E0),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(d.status,
                        style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700,
                          color: d.status == 'VERIFIED' ? const Color(0xFF2E7D32)
                              : d.status == 'REJECTED' ? Colors.red
                              : Colors.orange)),
                  ),
                ]),
              )),
          ],
        ),
      );
    });
  }

  Widget _buildCACard() {
    return Obx(() {
      final _ = controller.data.tickets.length;
      final ca = controller.myCA;
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade100),
        ),
        child: ca == null
            ? Row(children: [
                const Icon(Icons.person_off_outlined, color: Colors.grey),
                const SizedBox(width: 12),
                Text('No CA assigned yet.\nPlease wait for Admin assignment.',
                    style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
              ])
            : Row(children: [
                CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(ca.avatarUrl),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Your CA Expert', style: GoogleFonts.inter(fontSize: 11, color: Colors.grey)),
                    Text(ca.name, style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 14)),
                    Text(ca.role, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
                  ]),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.chat_outlined, size: 14, color: Color(0xFF0056D2)),
                    const SizedBox(width: 4),
                    Text('Message', style: GoogleFonts.inter(fontSize: 12, color: const Color(0xFF0056D2), fontWeight: FontWeight.w600)),
                  ]),
                ),
              ]),
      );
    });
  }
}
