import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../data/app_data_service.dart';

class TicketDetailController extends GetxController {
  final data = Get.find<AppDataService>();
  final noteText = ''.obs;
  final chatController = TextEditingController();
  final noteController = TextEditingController();

  // Get ticketId from arguments instead of hardcoding
  String get ticketId => Get.arguments ?? 'tkt_001';

  AppTicket? get ticket =>
      data.tickets.firstWhereOrNull((t) => t.id == ticketId);

  AppClient? get client =>
      ticket != null ? data.getClient(ticket!.clientId) : null;

  CAUser? get assignedCA =>
      ticket?.assignedCaId != null ? data.getCA(ticket!.assignedCaId!) : null;

  List<AppDocument> get documents => ticket?.documents ?? [];
  List<TicketActivity> get activities => ticket?.activities ?? [];
  List<ChatMessage> get messages => ticket?.messages ?? [];

  void sendMessage() {
    final text = chatController.text.trim();
    if (text.isEmpty) return;

    ticket?.messages.add(ChatMessage(
      senderName: 'CA Anirudh', // In a real app, this would be the logged-in user
      text: text,
      time: DateFormat('hh:mm a').format(DateTime.now()),
      isMe: true,
    ));
    
    data.tickets.refresh();
    chatController.clear();
  }

  void approveDocument(String docId) {
    data.updateDocumentStatus(ticketId, docId, 'VERIFIED');
    final doc = documents.firstWhereOrNull((d) => d.id == docId);
    Get.snackbar('Approved', '${doc?.name ?? 'Document'} verified.',
        backgroundColor: const Color(0xFF4CAF50),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM);
  }

  void rejectDocument(String docId) {
    data.updateDocumentStatus(ticketId, docId, 'REJECTED');
    final doc = documents.firstWhereOrNull((d) => d.id == docId);
    Get.snackbar('Rejected', '${doc?.name ?? 'Document'} rejected.',
        backgroundColor: const Color(0xFFE53935),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM);
  }

  void updateStatus(TicketStatus newStatus) {
    data.updateTicketStatus(ticketId, newStatus);
    Get.snackbar('Updated', 'Status → ${newStatus.label}',
        snackPosition: SnackPosition.BOTTOM);
  }

  void saveNote() {
    final text = noteText.value.trim();
    if (text.isEmpty) return;
    ticket?.activities.add(TicketActivity(
      title: 'Internal Note',
      subtitle: 'Just now • $text',
    ));
    data.tickets.refresh();
    noteText.value = '';
    noteController.clear();
    Get.snackbar('Note Saved', 'Added to activity timeline.',
        snackPosition: SnackPosition.BOTTOM);
  }

  @override
  void onClose() {
    chatController.dispose();
    noteController.dispose();
    super.onClose();
  }
}