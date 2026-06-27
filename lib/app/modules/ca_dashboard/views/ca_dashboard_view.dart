import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../data/app_data_service.dart';
import '../../../data/session_controller.dart';
import '../../../routes/app_routes.dart';
import '../../../widgets/app_sidebar.dart';
import '../controllers/ca_dashboard_controller.dart';

class CaDashboardView extends GetView<CaDashboardController> {
  const CaDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Row(
        children: [
          AppSidebar(activeRoute: AppRoutes.CA_DASHBOARD),
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 24),
                        _buildTaskCards(),
                        const SizedBox(height: 24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: _buildClientPortfolio()),
                            const SizedBox(width: 16),
                            Expanded(flex: 3, child: _buildRightPanel()),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _buildDocumentBar(),
                        const SizedBox(height: 16),
                        Center(
                          child: Text(
                            '© 2024 VL TAXFLOW FINANCIAL SERVICES • SECURE 256-BIT AES ENCRYPTION ENABLED',
                            style: GoogleFonts.inter(fontSize: 11, color: Colors.grey),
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
          Expanded(
            child: Container(
              height: 38,
              decoration: BoxDecoration(color: const Color(0xFFF5F6F8), borderRadius: BorderRadius.circular(20)),
              child: Row(children: [
                const SizedBox(width: 12),
                const Icon(Icons.search, size: 18, color: Colors.grey),
                const SizedBox(width: 8),
                Text('Search clients, PAN, or return ID...', style: GoogleFonts.inter(color: Colors.grey, fontSize: 13)),
              ]),
            ),
          ),
          const SizedBox(width: 24),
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
          const SizedBox(width: 16),
          Stack(children: [
            const Icon(Icons.notifications_outlined, size: 22),
            Positioned(top: 0, right: 0, child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle))),
          ]),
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

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Expert Dashboard', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700)),
            Text('Reviewing your workflow for Tuesday, Oct 24.', style: GoogleFonts.inter(fontSize: 13, color: Colors.grey)),
          ],
        ),
        Row(children: [
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.calendar_today_outlined, size: 16),
            label: Text('Schedule Call', style: GoogleFonts.inter(fontSize: 13)),
            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
          ),
          const SizedBox(width: 12),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.upload_outlined, size: 16, color: Colors.white),
            label: Text('Bulk Import', style: GoogleFonts.inter(fontSize: 13, color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A1A2E),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ]),
      ],
    );
  }

  Widget _buildTaskCards() {
    return Obx(() {
      // triggers rebuild when any ticket changes
      final _ = controller.data.tickets.length;
      return Row(children: [
        _taskCard(
          icon: Icons.assignment_outlined,
          count: controller.totalAssigned.toString(),
          label: 'Total Assigned',
          sub: 'Cases in your portfolio',
          showProgress: true,
        ),
        const SizedBox(width: 16),
        _taskCard(
          icon: Icons.rate_review_outlined,
          count: controller.pendingReviews.toString(),
          label: 'Under Review',
          sub: 'Active review in progress',
          showAvatars: true,
        ),
        const SizedBox(width: 16),
        _taskCard(
          icon: Icons.email_outlined,
          count: controller.awaitingClient.toString(),
          label: 'Awaiting Approval',
          sub: 'Sent to clients for approval',
          showRemind: true,
        ),
        const SizedBox(width: 16),
        _taskCard(
          icon: Icons.check_circle_outline,
          iconColor: const Color(0xFF4CAF50),
          count: controller.readyForFiling.toString(),
          label: 'Ready for Filing',
          sub: 'Final validation successful',
          showFileNow: true,
        ),
      ]);
    });
  }

  Widget _taskCard({
    required IconData icon,
    Color? iconColor,
    required String count,
    required String label,
    required String sub,
    bool showProgress = false,
    bool showAvatars = false,
    bool showRemind = false,
    bool showFileNow = false,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, size: 22, color: iconColor ?? const Color(0xFF0056D2)),
                Text(count, style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 8),
            Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 4),
            Text(sub, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 12),
            if (showProgress) LinearProgressIndicator(value: 0.4, backgroundColor: Colors.grey.shade200, color: const Color(0xFF0056D2)),
            if (showAvatars)
              Row(children: [
                for (int i = 1; i <= 3; i++)
                  Align(
                    widthFactor: 0.7,
                    child: CircleAvatar(radius: 12, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=$i')),
                  ),
                const SizedBox(width: 8),
                Text('+6', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
              ]),
            if (showRemind)
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                child: Text('Send Reminders >', style: GoogleFonts.inter(fontSize: 13, color: Color(0xFF0056D2))),
              ),
            if (showFileNow)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text('File Now', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildClientPortfolio() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Client Portfolio', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15)),
              Row(children: [
                const Icon(Icons.filter_list, size: 20, color: Colors.grey),
                const SizedBox(width: 12),
                const Icon(Icons.download_outlined, size: 20, color: Colors.grey),
              ]),
            ],
          ),
          const SizedBox(height: 16),
          Obx(() {
            final _ = controller.data.tickets.length;
            final tickets = controller.myTickets;
            if (tickets.isEmpty) {
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Center(child: Text('No tickets assigned yet.', style: GoogleFonts.inter(color: Colors.grey))),
              );
            }
            return Table(
              columnWidths: const {
                0: FlexColumnWidth(3),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(2),
                3: FlexColumnWidth(2),
                4: FlexColumnWidth(2),
              },
              children: [
                TableRow(
                  decoration: BoxDecoration(color: Colors.grey.shade50),
                  children: ['CLIENT NAME', 'PAN', 'RETURN TYPE', 'STATUS', 'ACTION']
                      .map((h) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                            child: Text(h, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.grey, letterSpacing: 0.4)),
                          ))
                      .toList(),
                ),
                ...tickets.map((t) {
                  final client = controller.data.getClient(t.clientId);
                  return _liveClientRow(t, client);
                }),
              ],
            );
          }),
        ],
      ),
    );
  }

  TableRow _liveClientRow(AppTicket t, AppClient? client) {
    Color statusColor;
    Color statusBg;
    switch (t.status) {
      case TicketStatus.underReview:
        statusColor = Colors.orange; statusBg = const Color(0xFFFFF3E0); break;
      case TicketStatus.filed: case TicketStatus.closed:
        statusColor = const Color(0xFF2E7D32); statusBg = const Color(0xFFE8F5E9); break;
      case TicketStatus.awaitingDocuments:
        statusColor = const Color(0xFF0056D2); statusBg = const Color(0xFFE3F2FD); break;
      case TicketStatus.readyForFiling:
        statusColor = Colors.purple; statusBg = const Color(0xFFF3E5F5); break;
      case TicketStatus.awaitingClientApproval:
        statusColor = Colors.teal; statusBg = const Color(0xFFE0F7FA); break;
      default:
        statusColor = Colors.grey; statusBg = Colors.grey.shade100;
    }

    final initials = (client?.name ?? '?').split(' ').map((w) => w.isNotEmpty ? w[0] : '').take(2).join();

    return TableRow(
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade100))),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          child: Row(children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFFE3F2FD),
              child: Text(initials, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF0056D2))),
            ),
            const SizedBox(width: 8),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(client?.name ?? '—', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
                Text(t.ticketNumber, style: GoogleFonts.inter(fontSize: 11, color: Colors.grey)),
              ],
            )),
          ]),
        ),
        _tCell(client?.pan ?? '—'),
        _tCell(t.returnType),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(6)),
            child: Text(t.status.badge, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: statusColor)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: PopupMenuButton<TicketStatus>(
            tooltip: 'Update Status',
            onSelected: (s) => controller.updateStatus(t.id, s),
            itemBuilder: (_) => [
              TicketStatus.underReview,
              TicketStatus.awaitingClientApproval,
              TicketStatus.readyForFiling,
              TicketStatus.filed,
            ].map((s) => PopupMenuItem(value: s, child: Text(s.label, style: GoogleFonts.inter(fontSize: 13)))).toList(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF0056D2)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Text('Update', style: GoogleFonts.inter(color: const Color(0xFF0056D2), fontSize: 12, fontWeight: FontWeight.w600)),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_drop_down, size: 16, color: Color(0xFF0056D2)),
              ]),
            ),
          ),
        ),
      ],
    );
  }

  Widget _tCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Text(text, style: GoogleFonts.inter(fontSize: 13)),
    );
  }

  Widget _buildRightPanel() {
    return Column(
      children: [
        _buildRevenueCard(),
        const SizedBox(height: 16),
        _buildAlertsCard(),
      ],
    );
  }

  Widget _buildRevenueCard() {
    final bars = [0.4, 0.5, 0.6, 0.55, 0.7, 0.85, 1.0];
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Revenue Growth', style: GoogleFonts.inter(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 8),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text('₹14.2L', style: GoogleFonts.inter(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(width: 8),
            Text('+12.4%', style: GoogleFonts.inter(color: const Color(0xFF4CAF50), fontSize: 14, fontWeight: FontWeight.w600)),
          ]),
          Text('Current Financial Year\nPerformance', style: GoogleFonts.inter(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 16),
          SizedBox(
            height: 60,
            child: BarChart(
              BarChartData(
                barGroups: bars.asMap().entries.map((e) => BarChartGroupData(
                  x: e.key,
                  barRods: [BarChartRodData(toY: e.value * 100, color: Colors.white.withOpacity(0.6), width: 14, borderRadius: BorderRadius.circular(4))],
                )).toList(),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: const FlTitlesData(show: false),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertsCard() {
    return Obx(() {
      final _ = controller.data.tickets.length;
      final myTickets = controller.myTickets;
      // Build live alerts from ticket states
      final alerts = <Map<String, dynamic>>[];
      for (final t in myTickets) {
        final client = controller.data.getClient(t.clientId);
        final name = client?.name ?? t.clientId;
        if (t.documents.any((d) => d.status == 'PENDING')) {
          alerts.add({'icon': Icons.upload_file_outlined, 'color': const Color(0xFF0056D2), 'bg': const Color(0xFFE3F2FD), 'title': 'Document Pending', 'sub': '$name has documents awaiting review.'});
        }
        if (t.status == TicketStatus.awaitingDocuments) {
          alerts.add({'icon': Icons.notifications_outlined, 'color': Colors.orange, 'bg': const Color(0xFFFFF3E0), 'title': 'Awaiting Documents', 'sub': '$name needs to upload required files.'});
        }
        if (t.status == TicketStatus.readyForFiling) {
          alerts.add({'icon': Icons.check_circle_outline, 'color': Colors.purple, 'bg': const Color(0xFFF3E5F5), 'title': 'Ready to File', 'sub': '${t.ticketNumber} for $name is ready.'});
        }
      }
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Alerts', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: alerts.isEmpty ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(alerts.isEmpty ? 'ALL CLEAR' : '${alerts.length} ALERTS',
                      style: GoogleFonts.inter(color: alerts.isEmpty ? const Color(0xFF2E7D32) : Colors.red, fontSize: 11, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (alerts.isEmpty)
              Text('No active alerts.', style: GoogleFonts.inter(color: Colors.grey, fontSize: 13))
            else
              ...alerts.map((a) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: a['bg'] as Color, borderRadius: BorderRadius.circular(8)),
                    child: Icon(a['icon'] as IconData, size: 16, color: a['color'] as Color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(a['title'] as String, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600)),
                    Text(a['sub'] as String, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
                  ])),
                ]),
              )),
          ],
        ),
      );
    });
  }

  Widget _buildDocumentBar() {
    return Row(children: [
      Expanded(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFFFFEBEE), borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.picture_as_pdf, color: Colors.red, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Audit_Summary_Draft_V2.pdf', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13)),
                Text('Uploaded by Admin • 4.2 MB', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
              ]),
            ),
            const Icon(Icons.remove_red_eye_outlined, color: Colors.grey),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFF0056D2), borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.download, color: Colors.white, size: 18),
            ),
          ]),
        ),
      ),
      const SizedBox(width: 16),
      Expanded(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.table_chart_outlined, color: Color(0xFF4CAF50), size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Client_Questionnaire_2024.xlsx', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13)),
                Text('Shared with 14 clients • 11 MB', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
              ]),
            ),
            const Icon(Icons.remove_red_eye_outlined, color: Colors.grey),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFF0056D2), borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.download, color: Colors.white, size: 18),
            ),
          ]),
        ),
      ),
    ]);
  }
}
