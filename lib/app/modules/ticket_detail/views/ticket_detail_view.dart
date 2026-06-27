import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../data/app_data_service.dart';
import '../../../routes/app_routes.dart';
import '../../../widgets/app_sidebar.dart';
import '../controllers/ticket_detail_controller.dart';

class TicketDetailView extends GetView<TicketDetailController> {
  const TicketDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Row(
        children: [
          AppSidebar(activeRoute: AppRoutes.TICKET_DETAIL),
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
            // LEFT COLUMN (Wider)
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info Cards
                  Row(
                    children: [
                      Obx(() {
                        final _ = controller.data.tickets.length;
                        return _buildInfoCard('Assessment Year', controller.ticket?.assessmentYear ?? '2024-25');
                      }),
                      const SizedBox(width: 16),
                      Obx(() {
                        final _ = controller.data.tickets.length;
                        return _buildInfoCard('Estimated Refund', '₹${NumberFormat('#,##0').format(controller.ticket?.estimatedRefund ?? 0)}');
                      }),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Client Information
                  const Text('Client Information', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
                    child: Column(
                      children: [
                        Obx(() {
                          final _ = controller.data.tickets.length;
                          final client = controller.client;
                          return Column(children: [
                            _buildClientRow('Client Name', client?.name ?? '—'),
                            const Divider(),
                            _buildClientRow('PAN Number', client?.pan ?? '—', isBold: true),
                            const Divider(),
                            _buildClientRow('Return Type', controller.ticket?.returnType ?? '—'),
                            const Divider(),
                            _buildClientRow('Assessment Year', controller.ticket?.assessmentYear ?? '—'),
                          ]);
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Activity Timeline
                  const Text('Activity Timeline', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: Obx(() {
                      final _ = controller.data.tickets.length;
                      return Column(
                        children: controller.activities.map((a) => _buildTimelineItem(a)).toList(),
                      );
                    }),
                  ),

                  // Chat & Notes
                  const SizedBox(height: 24),
                  const Text('CLIENT COMMUNICATION', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Obx(() {
                          return Column(
                            children: controller.messages.map((msg) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: msg.isMe ? const Color(0xFF0056D2) : Colors.grey.shade100,
                                    borderRadius: BorderRadius.only(
                                      topLeft: const Radius.circular(12),
                                      topRight: const Radius.circular(12),
                                      bottomRight: msg.isMe ? const Radius.circular(12) : Radius.zero,
                                      bottomLeft: msg.isMe ? Radius.zero : const Radius.circular(12),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(msg.text,
                                          style: GoogleFonts.inter(
                                            color: msg.isMe ? Colors.white : Colors.black87,
                                            fontSize: 14,
                                          )),
                                      const SizedBox(height: 4),
                                      Align(
                                        alignment: Alignment.bottomRight,
                                        child: Text(msg.time,
                                            style: GoogleFonts.inter(
                                              color: msg.isMe ? Colors.white70 : Colors.grey,
                                              fontSize: 10,
                                            )),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        }),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: controller.chatController,
                                decoration: InputDecoration(
                                  hintText: 'Type a message...',
                                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide: BorderSide(color: Colors.grey.shade300),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                    borderSide: BorderSide(color: Colors.grey.shade300),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () => controller.sendMessage(),
                              child: const CircleAvatar(
                                backgroundColor: Color(0xFF0056D2),
                                radius: 20,
                                child: Icon(Icons.send, color: Colors.white, size: 18),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Internal Audit Notes', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 12),
                        TextField(
                          controller: controller.noteController,
                          maxLines: 3,
                          onChanged: (v) => controller.noteText.value = v,
                          decoration: InputDecoration(
                            hintText: 'Add a note for yourself or colleagues...',
                            hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                            filled: true,
                            fillColor: const Color(0xFFF5F6F8),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.all(12),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                            onPressed: () => controller.saveNote(),
                            child: const Text('Save Note', style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 24),

            // RIGHT COLUMN (Smaller)
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Document Repository', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      TextButton(onPressed: () {}, child: const Text('Sort by: Recent First')),
                    ],
                  ),

                  // Doc 1: Form 16
                  Obx(() {
                    final _ = controller.data.tickets.length;
                    if (controller.documents.isEmpty) return const Padding(padding: EdgeInsets.all(8), child: Text('No documents uploaded yet.'));

                    return Column(
                      children: controller.documents.map((doc) {

                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: doc.fileType == 'pdf' ? const Color(0xFFFFF0F0) : const Color(0xFFE3F2FD),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Icon(
                                      doc.fileType == 'pdf' ? Icons.picture_as_pdf : Icons.folder_zip,
                                      color: doc.fileType == 'pdf' ? Colors.red : const Color(0xFF0056D2),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(doc.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                                        const SizedBox(height: 4),
                                        Text('Uploaded on ${doc.uploadedDate} • ${doc.size}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                      ],
                                    ),
                                  ),
                                  if (doc.status == 'OCR_READY' || doc.status == 'VERIFIED')
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(color: const Color(0xFFE3F2FD), borderRadius: BorderRadius.circular(12)),
                                      child: Text(doc.status, style: const TextStyle(color: Color(0xFF0056D2), fontSize: 10, fontWeight: FontWeight.bold)),
                                    ),
                                ],
                              ),
                              if (doc.detectedGrossSalary != null) ...[
                                const SizedBox(height: 16),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(color: const Color(0xFFF5F6F8), borderRadius: BorderRadius.circular(8)),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('DETECTED GROSS', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                          const Text('SALARY', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                          Text('₹ ${NumberFormat('#,##,##0').format(doc.detectedGrossSalary)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text('TAX DEDUCTED', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                          const Text('(TDS)', style: TextStyle(fontSize: 10, color: Colors.grey)),
                                          Text('₹ ${NumberFormat('#,##,##0').format(doc.detectedTds ?? 0)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                      TextButton(onPressed: () {}, child: const Text('Verify Data', style: TextStyle(color: Color(0xFF0056D2)))),
                                    ],
                                  ),
                                ),
                              ],
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF00C853)),
                                    onPressed: () => controller.approveDocument(doc.id),
                                    icon: const Icon(Icons.check, size: 16, color: Colors.white),
                                    label: const Text('Approve', style: TextStyle(color: Colors.white)),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton.icon(
                                    style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: const BorderSide(color: Colors.red)),
                                    onPressed: () => controller.rejectDocument(doc.id),
                                    icon: const Icon(Icons.close, size: 16),
                                    label: const Text('Reject'),
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.remove_red_eye_outlined, color: Colors.grey),
                                ],
                              )
                            ],
                          ),
                        );
                      }).toList(),
                    );
                  }),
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
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, size: 20),
            onPressed: () => Get.back(),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Obx(() {
              final _ = controller.data.tickets.length;
              final ticket = controller.ticket;
              final client = controller.client;
              return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text(
                    '${ticket?.returnType ?? 'ITR'} Filing: ${client?.name ?? '—'}',
                    style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(color: const Color(0xFFFFF3E0), borderRadius: BorderRadius.circular(20)),
                    child: Text(ticket?.status.badge ?? 'PENDING', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.orange)),
                  ),
                ]),
                Text(
                  'Ticket ID: ${ticket?.ticketNumber ?? '—'} • ${ticket?.assessmentYear ?? ''}',
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.grey),
                ),
              ],
            );
            }),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.search, size: 20, color: Colors.grey),
          const SizedBox(width: 16),
          Text('Search transactions...', style: GoogleFonts.inter(color: Colors.grey.shade400, fontSize: 13)),
          const Spacer(),
          const Icon(Icons.notifications_outlined, size: 22, color: Colors.grey),
          const SizedBox(width: 16),
          const Icon(Icons.help_outline, size: 22, color: Colors.grey),
          const SizedBox(width: 16),
          Obx(() => CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage(controller.assignedCA?.avatarUrl ?? 'https://i.pravatar.cc/150?img=12'),
              )),
          const SizedBox(width: 16),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.info_outline, size: 16),
            label: Text('Request More Info', style: GoogleFonts.inter(fontSize: 13)),
            style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10)),
          ),
          const SizedBox(width: 12),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0056D2),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
            onPressed: () {},
            icon: const Icon(Icons.description_outlined, color: Colors.white, size: 16),
            label: Text('Prepare Draft', style: GoogleFonts.inter(color: Colors.white, fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: GoogleFonts.inter(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 4),
            Text(value, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildClientRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.inter(color: Colors.grey)),
          Text(value, style: GoogleFonts.inter(fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(TicketActivity model) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: model.isCompleted ? const Color(0xFF0056D2) : Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.check, size: 12, color: model.isCompleted ? Colors.white : Colors.grey),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(model.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(model.subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}