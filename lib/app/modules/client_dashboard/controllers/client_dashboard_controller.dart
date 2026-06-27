import 'package:get/get.dart';

import '../../../data/app_data_service.dart';
import '../../../data/session_controller.dart';

class ClientDashboardController extends GetxController {
  final data = Get.find<AppDataService>();
  final session = Get.find<SessionController>();

  // Use the ID from the active session
  String get myClientId => session.userId.value;

  AppClient? get myClient => data.getClient(myClientId);

  AppTicket? get myTicket =>
      data.tickets.firstWhereOrNull((t) => t.clientId == myClientId);

  CAUser? get myCA =>
      myTicket?.assignedCaId != null ? data.getCA(myTicket!.assignedCaId!) : null;

  String get currentStatus => myTicket?.status.label ?? 'Pending';

  int get progressPercent {
    switch (myTicket?.status) {
      case TicketStatus.detailsReceived:   return 10;
      case TicketStatus.assigned:          return 25;
      case TicketStatus.underReview:       return 55;
      case TicketStatus.awaitingClientApproval: return 75;
      case TicketStatus.readyForFiling:    return 85;
      case TicketStatus.filed:             return 100;
      case TicketStatus.closed:            return 100;
      default:                             return 10;
    }
  }

  int get pendingDocCount =>
      myTicket?.documents.where((d) => d.status == 'PENDING').length ?? 0;

  List<Map<String, String>> get timelineSteps {
    final status = myTicket?.status ?? TicketStatus.detailsReceived;
    final allSteps = [
      TicketStatus.detailsReceived,
      TicketStatus.assigned,
      TicketStatus.underReview,
      TicketStatus.awaitingClientApproval,
      TicketStatus.readyForFiling,
      TicketStatus.filed,
    ];
    final currentIdx = allSteps.indexOf(status);
    return allSteps.asMap().entries.map((e) {
      String stepStatus;
      if (e.key < currentIdx) stepStatus = 'completed';
      else if (e.key == currentIdx) stepStatus = 'active';
      else stepStatus = 'pending';
      return {'label': e.value.label, 'status': stepStatus};
    }).toList();
  }
}
