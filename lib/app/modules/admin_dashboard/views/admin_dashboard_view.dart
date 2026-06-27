import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../data/app_data_service.dart';
import '../../../data/models/dashboard_models.dart';
import '../../../data/session_controller.dart';
import '../../../routes/app_routes.dart';
import '../../../widgets/app_sidebar.dart';
import '../controllers/admin_dashboard_controller.dart';

class AdminDashboardView extends GetView<AdminDashboardController> {
  const AdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Row(
        children: [
          AppSidebar(activeRoute: AppRoutes.ADMIN_DASHBOARD),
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
                        _buildMetricCards(),
                        const SizedBox(height: 24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: _buildChartCard()),
                            const SizedBox(width: 16),
                            Expanded(flex: 3, child: _buildAssignmentCenter()),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 5, child: _buildPaymentMonitoring()),
                            const SizedBox(width: 16),
                            Expanded(flex: 3, child: _buildGlobalActivity()),
                          ],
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
              decoration: BoxDecoration(
                color: const Color(0xFFF5F6F8),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),
                  const Icon(Icons.search, size: 18, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text('Search tickets, returns or CAs...',
                      style: GoogleFonts.inter(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF4CAF50), shape: BoxShape.circle)),
                const SizedBox(width: 6),
                Text('System Healthy', style: GoogleFonts.inter(fontSize: 12, color: Color(0xFF2E7D32), fontWeight: FontWeight.w500)),
              ],
            ),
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
            Text('Enterprise Overview',
                style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700)),
            Text('Real-time governance and operational metrics for VL TaxFlow.',
                style: GoogleFonts.inter(fontSize: 13, color: Colors.grey)),
          ],
        ),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.calendar_today_outlined, size: 16),
              label: Text('Last 30 Days', style: GoogleFonts.inter(fontSize: 13)),
              style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () => _showCreateCaDialog(),
              icon: const Icon(Icons.person_add_alt_1_outlined, size: 16, color: Colors.white),
              label: Text('Create CA Expert', style: GoogleFonts.inter(fontSize: 13, color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0056D2),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.download_outlined, size: 16, color: Colors.white),
              label: Text('Export PDF', style: GoogleFonts.inter(fontSize: 13, color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A1A2E),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMetricCards() {
    final data = Get.find<AppDataService>();
    return Obx(() {
      // reading data.tickets triggers rebuild on any ticket change
      final _ = data.tickets.length;
      return Row(children: [
        _metricCard(
          icon: Icons.confirmation_number_outlined,
          iconColor: const Color(0xFF0056D2),
          iconBg: const Color(0xFFE3F2FD),
          badge: '${data.totalActiveTickets} active',
          badgeColor: const Color(0xFF0056D2),
          label: 'TOTAL ACTIVE\nTICKETS',
          value: data.totalActiveTickets.toString(),
        ),
        const SizedBox(width: 16),
        _metricCard(
          icon: Icons.monetization_on_outlined,
          iconColor: const Color(0xFF4CAF50),
          iconBg: const Color(0xFFE8F5E9),
          badge: 'Collected',
          badgeColor: const Color(0xFF4CAF50),
          label: 'TOTAL REVENUE',
          value: controller.totalRevenueFormatted,
        ),
        const SizedBox(width: 16),
        _metricCard(
          icon: Icons.assignment_late_outlined,
          iconColor: Colors.orange,
          iconBg: const Color(0xFFFFF3E0),
          badge: data.unassignedCount > 0 ? 'Needs Attention' : 'All Assigned',
          badgeColor: data.unassignedCount > 0 ? Colors.orange : const Color(0xFF4CAF50),
          label: 'UNASSIGNED\nREQUESTS',
          value: data.unassignedCount.toString(),
          borderColor: data.unassignedCount > 0 ? Colors.orange : null,
        ),
        const SizedBox(width: 16),
        _metricCard(
          icon: Icons.check_circle_outline,
          iconColor: Colors.purple,
          iconBg: const Color(0xFFF3E5F5),
          label: 'FILED THIS YEAR',
          value: data.filedCount.toString(),
          showToggle: false,
        ),
      ]);
    });
  }

  Widget _metricCard({
    required IconData icon,
    required Color iconColor,
    required Color iconBg,
    String? badge,
    Color? badgeColor,
    required String label,
    required String value,
    Color? borderColor,
    bool showToggle = false,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: borderColor != null ? Border.all(color: borderColor, width: 2) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(8)),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                if (badge != null)
                  Text(badge,
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: badgeColor ?? Colors.grey)),
                if (showToggle)
                  Switch(value: true, onChanged: (_) {}, activeColor: const Color(0xFF0056D2)),
              ],
            ),
            const SizedBox(height: 16),
            Text(label,
                style: GoogleFonts.inter(fontSize: 11, color: Colors.grey, letterSpacing: 0.3)),
            const SizedBox(height: 4),
            Text(value,
                style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }

  Widget _buildChartCard() {
    final months = ['May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct'];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Monthly Filing Trends', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15)),
              Obx(() => DropdownButton<String>(
                value: controller.selectedFY.value,
                underline: const SizedBox(),
                style: GoogleFonts.inter(fontSize: 13, color: Colors.black),
                items: ['FY 2023-24', 'FY 2022-23'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                onChanged: (v) => controller.selectedFY.value = v!,
              )),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: Obx(() {
              final individualSpots = controller.individualFilingStats.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList();
              final corporateSpots = controller.corporateFilingStats.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList();
              
              return LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (_) => FlLine(color: Colors.grey.shade200, strokeWidth: 1),
                  ),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (v, _) {
                          final months = ['May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct'];
                          if (v.toInt() >= 0 && v.toInt() < months.length) {
                            return Text(months[v.toInt()], style: GoogleFonts.inter(fontSize: 11, color: Colors.grey));
                          }
                          return const SizedBox();
                        },
                        reservedSize: 28,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (v, _) => Text(v.toInt().toString(), style: GoogleFonts.inter(fontSize: 10, color: Colors.grey)),
                      ),
                    ),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: individualSpots,
                      isCurved: true,
                      color: const Color(0xFF0056D2),
                      barWidth: 2.5,
                      belowBarData: BarAreaData(
                        show: true,
                        color: const Color(0xFF0056D2).withOpacity(0.1),
                      ),
                      dotData: const FlDotData(show: false),
                    ),
                    LineChartBarData(
                      spots: corporateSpots,
                      isCurved: true,
                      color: const Color(0xFF4CAF50),
                      barWidth: 2.5,
                      belowBarData: BarAreaData(
                        show: true,
                        color: const Color(0xFF4CAF50).withOpacity(0.1),
                      ),
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (_, __, ___, ____) => FlDotCirclePainter(
                          radius: 4,
                          color: const Color(0xFF4CAF50),
                          strokeWidth: 2,
                          strokeColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _legendDot(const Color(0xFF0056D2), 'Individual ITR'),
              const SizedBox(width: 24),
              _legendDot(const Color(0xFF4CAF50), 'Corporate Tax'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legendDot(Color color, String label) {
    return Row(children: [
      Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 6),
      Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
    ]);
  }

  Widget _buildAssignmentCenter() {
    final data = Get.find<AppDataService>();
    return Obx(() {
      final _ = data.tickets.length;
      final unassigned = data.unassignedTickets();
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Assignment Center', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: unassigned.isEmpty ? const Color(0xFFE8F5E9) : Colors.red,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    unassigned.isEmpty ? 'ALL ASSIGNED' : '${unassigned.length} PENDING',
                    style: GoogleFonts.inter(
                      color: unassigned.isEmpty ? const Color(0xFF2E7D32) : Colors.white,
                      fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (unassigned.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(child: Text('All tickets are assigned ✓',
                    style: GoogleFonts.inter(color: Colors.grey, fontSize: 13))),
              )
            else
              ...unassigned.map((t) {
                final client = data.getClient(t.clientId);
                return _assignmentItem(
                  ticketId: t.id,
                  ticketNumber: t.ticketNumber,
                  type: t.returnType,
                  clientName: client?.name ?? '—',
                  data: data,
                );
              }),
          ],
        ),
      );
    });
  }

  Widget _assignmentItem({
    required String ticketId,
    required String ticketNumber,
    required String type,
    required String clientName,
    required AppDataService data,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange.shade200),
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xFFFFFDE7),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$ticketNumber • $type',
                  style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(6)),
                child: Text('UNASSIGNED', style: GoogleFonts.inter(fontSize: 10, color: Colors.orange, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('Client: $clientName', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey.shade700)),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0056D2),
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              icon: const Icon(Icons.person_add_outlined, color: Colors.white, size: 16),
              onPressed: () => _showAssignDialog(ticketId, data),
              label: Text('Assign CA', style: GoogleFonts.inter(color: Colors.white, fontSize: 13)),
            ),
          ),
        ],
      ),
    );
  }

  void _showAssignDialog(String ticketId, AppDataService data) {
    final selectedCaId = Rxn<String>();
    Get.dialog(
      AlertDialog(
        title: Text('Assign CA Expert', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        content: SizedBox(
          width: 360,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Select a CA to assign this ticket:',
                  style: GoogleFonts.inter(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 16),
              ...data.caUsers.map((ca) => Obx(() => InkWell(
                onTap: () => selectedCaId.value = ca.id,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: selectedCaId.value == ca.id
                          ? const Color(0xFF0056D2)
                          : Colors.grey.shade200,
                      width: selectedCaId.value == ca.id ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(10),
                    color: selectedCaId.value == ca.id
                        ? const Color(0xFFE3F2FD)
                        : Colors.white,
                  ),
                  child: Row(children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(ca.avatarUrl),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ca.name, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13)),
                        Text('${ca.role} • ${ca.activeClients} active clients',
                            style: GoogleFonts.inter(fontSize: 11, color: Colors.grey)),
                      ],
                    )),
                    if (selectedCaId.value == ca.id)
                      const Icon(Icons.check_circle, color: Color(0xFF0056D2), size: 20),
                  ]),
                ),
              ))),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel', style: GoogleFonts.inter(color: Colors.grey)),
          ),
          Obx(() => ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0056D2),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: selectedCaId.value == null
                ? null
                : () {
                    controller.assignCA(ticketId, selectedCaId.value!);
                    Get.back();
                  },
            child: Text('Confirm Assignment',
                style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600)),
          )),
        ],
      ),
    );
  }

  Widget _buildPaymentMonitoring() {
    final data = Get.find<AppDataService>();
    return Obx(() => Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Payment Monitoring', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15)),
              Row(children: [
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF4CAF50), shape: BoxShape.circle)),
                const SizedBox(width: 4),
                Text('SUCCESS', style: GoogleFonts.inter(fontSize: 11, color: Color(0xFF4CAF50))),
                const SizedBox(width: 12),
                Container(width: 8, height: 8, decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle)),
                const SizedBox(width: 4),
                Text('PENDING', style: GoogleFonts.inter(fontSize: 11, color: Colors.orange)),
              ]),
            ],
          ),
          const SizedBox(height: 16),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(2),
              2: FlexColumnWidth(1.5),
              3: FlexColumnWidth(1.5),
              4: FlexColumnWidth(2),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(color: Colors.grey.shade50),
                children: ['Transaction ID', 'Client Name', 'Amount', 'Status', 'Date']
                    .map((h) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                          child: Text(h, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.grey)),
                        ))
                    .toList(),
              ),
              ...data.transactions.map((t) {
                final client = data.getClient(t.clientId);
                return TableRow(
                  decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade100))),
                  children: [
                    _cell(t.id),
                    _cell(client?.name ?? t.clientId),
                    _cell('₹${NumberFormat('#,##0').format(t.amount)}'),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: t.status == 'SUCCESS' ? const Color(0xFFE8F5E9) : const Color(0xFFFFF3E0),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(t.status,
                            style: GoogleFonts.inter(
                                fontSize: 11, fontWeight: FontWeight.w600,
                                color: t.status == 'SUCCESS' ? const Color(0xFF2E7D32) : Colors.orange)),
                      ),
                    ),
                    _cell(t.date),
                  ],
                );
              }),
            ],
          ),
        ],
      ),
    ));
  }

  Widget _cell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Text(text, style: GoogleFonts.inter(fontSize: 13)),
    );
  }

  Widget _buildGlobalActivity() {
    final data = Get.find<AppDataService>();
    return Obx(() {
      // collect last activity from each ticket, most recent first
      final entries = <Map<String, String>>[];
      for (final t in data.tickets) {
        final client = data.getClient(t.clientId);
        if (t.activities.isNotEmpty) {
          final last = t.activities.last;
          entries.add({
            'title': last.title,
            'sub': '${client?.name ?? ''} • ${t.ticketNumber}',
            'time': last.subtitle,
          });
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
                Text('Global Activity', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15)),
                TextButton(onPressed: () {}, child: Text('View History', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF0056D2)))),
              ],
            ),
            const SizedBox(height: 12),
            ...entries.map((e) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.history, size: 16, color: Color(0xFF0056D2)),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(e['title']!, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
                  Text(e['sub']!, style: GoogleFonts.inter(fontSize: 11, color: Colors.grey)),
                ])),
              ]),
            )),
          ],
        ),
      );
    });
  }

  void _showCreateCaDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final roleController = TextEditingController(text: 'Senior Associate');

    Get.dialog(
      AlertDialog(
        title: Text('Create New CA Expert', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Full Name', hintText: 'e.g. CA Rajesh Gupta'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: 'Email Address'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: roleController,
                decoration: const InputDecoration(labelText: 'Role / Designation'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text('Cancel', style: GoogleFonts.inter(color: Colors.grey))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0056D2)),
            onPressed: () {
              if (nameController.text.isNotEmpty && emailController.text.isNotEmpty) {
                controller.createCA(
                  name: nameController.text,
                  email: emailController.text,
                  password: passwordController.text,
                  role: roleController.text,
                );
                Get.back();
              }
            },
            child: Text('Create Account', style: GoogleFonts.inter(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
