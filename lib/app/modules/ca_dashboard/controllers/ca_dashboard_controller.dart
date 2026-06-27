import 'package:get/get.dart';

import '../../../data/app_data_service.dart';
import '../../../data/session_controller.dart';

class CaDashboardController extends GetxController {
  final data = Get.find<AppDataService>();
  final session = Get.find<SessionController>();

  // Use the ID from the active session
  String get myCaId => session.userId.value;

  List<AppTicket> get myTickets => data.ticketsForCA(myCaId);

  int get totalAssigned => myTickets.length;
  int get pendingReviews =>
      myTickets.where((t) => t.status == TicketStatus.underReview).length;
  int get awaitingClient =>
      myTickets.where((t) => t.status == TicketStatus.awaitingClientApproval).length;
  int get readyForFiling =>
      myTickets.where((t) => t.status == TicketStatus.readyForFiling).length;

  void updateStatus(String ticketId, TicketStatus newStatus) {
    data.updateTicketStatus(ticketId, newStatus);
    Get.snackbar(
      'Status Updated',
      'Ticket updated to: ${newStatus.label}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void sendReminder(String clientId) {
    final client = data.getClient(clientId);
    Get.snackbar(
      'Reminder Sent',
      'Reminder sent to ${client?.name ?? clientId}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
