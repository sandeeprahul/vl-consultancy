import 'package:get/get.dart';
import 'package:intl/intl.dart';

// ─── Core Enums ────────────────────────────────────────────────────────────────
enum TicketStatus {
  detailsReceived,
  assigned,
  underReview,
  awaitingClientApproval,
  readyForFiling,
  filed,
  closed,
  awaitingDocuments,
}

extension TicketStatusLabel on TicketStatus {
  String get label {
    switch (this) {
      case TicketStatus.detailsReceived:   return 'Details Received';
      case TicketStatus.assigned:          return 'Assigned';
      case TicketStatus.underReview:       return 'Under Review';
      case TicketStatus.awaitingClientApproval: return 'Awaiting Approval';
      case TicketStatus.readyForFiling:    return 'Ready for Filing';
      case TicketStatus.filed:             return 'Filed';
      case TicketStatus.closed:            return 'Closed';
      case TicketStatus.awaitingDocuments: return 'Awaiting Documents';
    }
  }

  String get badge {
    switch (this) {
      case TicketStatus.filed:   return 'FILED';
      case TicketStatus.closed:  return 'CLOSED';
      case TicketStatus.underReview: return 'IN REVIEW';
      case TicketStatus.assigned:    return 'ASSIGNED';
      case TicketStatus.awaitingClientApproval: return 'AWAITING APPROVAL';
      case TicketStatus.readyForFiling:  return 'READY TO FILE';
      case TicketStatus.awaitingDocuments: return 'AWAITING DOCS';
      default: return 'PENDING';
    }
  }
}

// ─── Models ───────────────────────────────────────────────────────────────────
class CAUser {
  final String id;
  final String name;
  final String email;
  final String role;
  final String avatarUrl;
  final int activeClients;

  const CAUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.avatarUrl,
    required this.activeClients,
  });
}

class AppClient {
  final String id;
  final String name;
  final String pan;
  final String phone;
  final String email;
  final String avatarUrl;
  final String returnType;

  const AppClient({
    required this.id,
    required this.name,
    required this.pan,
    required this.phone,
    required this.email,
    required this.avatarUrl,
    required this.returnType,
  });
}

class AppDocument {
  final String id;
  final String name;
  final String size;
  final String fileType;
  final String uploadedDate;
  String status; // PENDING / VERIFIED / REJECTED / OCR_READY
  final double? detectedGrossSalary;
  final double? detectedTds;

  AppDocument({
    required this.id,
    required this.name,
    required this.size,
    required this.fileType,
    required this.uploadedDate,
    this.status = 'PENDING',
    this.detectedGrossSalary,
    this.detectedTds,
  });
}

class ChatMessage {
  final String senderName;
  final String text;
  final String time;
  final bool isMe;

  ChatMessage({
    required this.senderName,
    required this.text,
    required this.time,
    required this.isMe,
  });
}

class TicketActivity {
  final String title;
  final String subtitle;
  final bool isCompleted;

  const TicketActivity({
    required this.title,
    required this.subtitle,
    this.isCompleted = true,
  });
}

class AppTicket {
  final String id;
  final String ticketNumber;
  final String clientId;
  final String returnType;
  final String assessmentYear;
  TicketStatus status;
  String? assignedCaId;
  final List<AppDocument> documents;
  final List<TicketActivity> activities;
  final List<ChatMessage> messages;
  final double estimatedRefund;
  final DateTime createdAt;

  AppTicket({
    required this.id,
    required this.ticketNumber,
    required this.clientId,
    required this.returnType,
    required this.assessmentYear,
    required this.status,
    this.assignedCaId,
    required this.documents,
    required this.activities,
    required this.messages,
    this.estimatedRefund = 0,
    DateTime? createdAt,
  }) : this.createdAt = createdAt ?? DateTime.now();
}

class AppTransaction {
  final String id;
  final String clientId;
  final double amount;
  String status;
  final String date;

  AppTransaction({
    required this.id,
    required this.clientId,
    required this.amount,
    required this.status,
    required this.date,
  });
}

// ─── The Central Data Service ─────────────────────────────────────────────────
class AppDataService extends GetxService {
  // ── CA Users (reactive) ─────────────────────────────────────────────────────
  final caUsers = <CAUser>[
    CAUser(id: 'ca_001', name: 'CA Anirudh Sharma', email: 'anirudh@vlconsultancy2026.com', role: 'Lead Associate', avatarUrl: 'https://i.pravatar.cc/150?img=5', activeClients: 24),
    CAUser(id: 'ca_002', name: 'CA Priya Nair', email: 'priya@vlconsultancy2026.com', role: 'Senior Associate', avatarUrl: 'https://i.pravatar.cc/150?img=16', activeClients: 18),
    CAUser(id: 'ca_003', name: 'CA Rahul Mehta', email: 'rahul@vlconsultancy2026.com', role: 'Associate', avatarUrl: 'https://i.pravatar.cc/150?img=7', activeClients: 11),
  ].obs;

  // ── Clients (reactive) ───────────────────────────────────────────────────────
  final clients = <AppClient>[
    AppClient(id: 'cl_001', name: 'Arjun Mehta', pan: 'ABCDE1234F', phone: '+91 98765 43210', email: 'arjun@email.com', avatarUrl: 'https://i.pravatar.cc/150?img=8', returnType: 'ITR-2'),
    AppClient(id: 'cl_002', name: 'Priya Sharma', pan: 'BHPKP9087G', phone: '+91 87654 32109', email: 'priya@email.com', avatarUrl: 'https://i.pravatar.cc/150?img=9', returnType: 'ITR-1'),
    AppClient(id: 'cl_003', name: 'Acme Solutions', pan: 'AACCA1234F', phone: '+91 11223 34455', email: 'acme@email.com', avatarUrl: 'https://i.pravatar.cc/150?img=12', returnType: 'ITR-6'),
    AppClient(id: 'cl_004', name: 'Rajesh Kumar', pan: 'CCAGH8821K', phone: '+91 99887 76655', email: 'rajesh@email.com', avatarUrl: 'https://i.pravatar.cc/150?img=11', returnType: 'ITR-3'),
  ].obs;

  // ── Tickets (reactive) ───────────────────────────────────────────────────────
  late final tickets = <AppTicket>[
    AppTicket(
      id: 'tkt_001',
      ticketNumber: '#TAX-2024-8902',
      clientId: 'cl_001',
      returnType: 'ITR-2',
      assessmentYear: '2024-25',
      status: TicketStatus.underReview,
      assignedCaId: 'ca_001',
      estimatedRefund: 42500,
      createdAt: DateTime(2024, 6, 12),
      documents: [
        AppDocument(
          id: 'doc_001',
          name: 'Form_16_Part_A_FY23-24.pdf',
          size: '2.4 MB',
          fileType: 'pdf',
          uploadedDate: 'Jun 14',
          status: 'OCR_READY',
          detectedGrossSalary: 2450000,
          detectedTds: 315000,
        ),
        AppDocument(id: 'doc_002', name: 'Investment_Proofs_80C.zip', size: '15.8 MB', fileType: 'zip', uploadedDate: 'Jun 14', status: 'PENDING'),
        AppDocument(id: 'doc_003', name: 'Form_16B_TDS.pdf', size: '1.1 MB', fileType: 'pdf', uploadedDate: 'Jun 15', status: 'PENDING'),
      ],
      activities: [
        TicketActivity(title: 'Ticket Created', subtitle: 'Jun 12, 2024 • 10:30 AM'),
        TicketActivity(title: 'Documents Uploaded by Client', subtitle: 'Jun 14, 2024 • 11:15 AM'),
        TicketActivity(title: 'Assigned to CA Anirudh Sharma', subtitle: 'Jun 15, 2024 • 09:00 AM'),
        TicketActivity(title: 'CA Review Started', subtitle: 'Jun 15, 2024 • 02:00 PM'),
      ],
      messages: [
        ChatMessage(
          senderName: 'CA Anirudh',
          text: 'Got it, Arjun. Checking the statement now. I might need the clear purchase dates for the US stocks mentioned.',
          time: '12:05 PM',
          isMe: true,
        ),
      ],
    ),
    AppTicket(
      id: 'tkt_002',
      ticketNumber: '#TAX-2024-8845',
      clientId: 'cl_002',
      returnType: 'ITR-1',
      assessmentYear: '2024-25',
      status: TicketStatus.filed,
      assignedCaId: 'ca_001',
      estimatedRefund: 12000,
      createdAt: DateTime(2024, 5, 18),
      documents: [
        AppDocument(id: 'doc_004', name: 'Form_16_Priya.pdf', size: '1.8 MB', fileType: 'pdf', uploadedDate: 'May 20', status: 'VERIFIED'),
      ],
      activities: [
        TicketActivity(title: 'Ticket Created', subtitle: 'May 18, 2024 • 09:00 AM'),
        TicketActivity(title: 'Documents Verified', subtitle: 'May 20, 2024 • 11:00 AM'),
        TicketActivity(title: 'Draft Shared with Client', subtitle: 'May 22, 2024 • 03:00 PM'),
        TicketActivity(title: 'Client Approved Draft', subtitle: 'May 23, 2024 • 10:00 AM'),
        TicketActivity(title: 'ITR Filed Successfully', subtitle: 'May 25, 2024 • 04:30 PM'),
      ],
      messages: [],
    ),
    AppTicket(
      id: 'tkt_003',
      ticketNumber: '#TAX-2024-9021',
      clientId: 'cl_003',
      returnType: 'ITR-6',
      assessmentYear: '2024-25',
      status: TicketStatus.detailsReceived,
      assignedCaId: null,
      estimatedRefund: 0,
      createdAt: DateTime(2024, 6, 20),
      documents: [],
      activities: [
        TicketActivity(title: 'Ticket Created', subtitle: 'Jun 20, 2024 • 08:00 AM'),
      ],
      messages: [],
    ),
    AppTicket(
      id: 'tkt_004',
      ticketNumber: '#TAX-2024-8777',
      clientId: 'cl_004',
      returnType: 'ITR-3',
      assessmentYear: '2024-25',
      status: TicketStatus.awaitingDocuments,
      assignedCaId: 'ca_002',
      estimatedRefund: 8500,
      createdAt: DateTime(2024, 6, 8),
      documents: [
        AppDocument(id: 'doc_005', name: 'Bank_Statement_Rajesh.pdf', size: '3.2 MB', fileType: 'pdf', uploadedDate: 'Jun 10', status: 'VERIFIED'),
      ],
      activities: [
        TicketActivity(title: 'Ticket Created', subtitle: 'Jun 8, 2024 • 10:00 AM'),
        TicketActivity(title: 'Assigned to CA Priya Nair', subtitle: 'Jun 9, 2024 • 09:00 AM'),
        TicketActivity(title: 'CA Requested More Documents', subtitle: 'Jun 10, 2024 • 11:00 AM'),
      ],
      messages: [],
    ),
  ].obs;

  // ── Transactions (reactive) ──────────────────────────────────────────────────
  final transactions = <AppTransaction>[
    AppTransaction(id: '#TXN-10293', clientId: 'cl_001', amount: 15000, status: 'SUCCESS', date: 'Jun 24, 11:20 AM'),
    AppTransaction(id: '#TXN-10292', clientId: 'cl_003', amount: 85500, status: 'PENDING', date: 'Jun 24, 10:45 AM'),
    AppTransaction(id: '#TXN-10291', clientId: 'cl_002', amount: 4200, status: 'SUCCESS', date: 'Jun 23, 04:12 PM'),
    AppTransaction(id: '#TXN-10290', clientId: 'cl_004', amount: 9000, status: 'PENDING', date: 'Jun 22, 02:00 PM'),
  ].obs;

  // ─── Helpers ────────────────────────────────────────────────────────────────
  AppClient? getClient(String id) =>
      clients.firstWhereOrNull((c) => c.id == id);

  CAUser? getCA(String id) =>
      caUsers.firstWhereOrNull((c) => c.id == id);

  List<AppTicket> ticketsForCA(String caId) =>
      tickets.where((t) => t.assignedCaId == caId).toList();

  List<AppTicket> unassignedTickets() =>
      tickets.where((t) => t.assignedCaId == null).toList();

  void addCA(CAUser ca) {
    caUsers.add(ca);
  }

  void addClient(AppClient client) {
    clients.add(client);
  }

  void createTicketForClient(AppClient client) {
    final ticketId = 'tkt_${DateTime.now().millisecondsSinceEpoch}';
    final ticketNumber = '#TAX-2024-${(1000 + tickets.length)}';
    
    final newTicket = AppTicket(
      id: ticketId,
      ticketNumber: ticketNumber,
      clientId: client.id,
      returnType: client.returnType,
      assessmentYear: '2024-25',
      status: TicketStatus.detailsReceived,
      createdAt: DateTime.now(),
      documents: [],
      activities: [
        TicketActivity(title: 'Ticket Created', subtitle: DateFormat('MMM dd, yyyy • hh:mm a').format(DateTime.now())),
      ],
      messages: [],
    );
    
    tickets.add(newTicket);
  }

  // Admin assigns a CA to a ticket — both Admin and CA dashboards update
  void assignCA(String ticketId, String caId) {
    final idx = tickets.indexWhere((t) => t.id == ticketId);
    if (idx == -1) return;
    final t = tickets[idx];
    final ca = getCA(caId);
    if (ca == null) return;
    t.assignedCaId = caId;
    t.status = TicketStatus.assigned;
    t.activities.add(TicketActivity(
      title: 'Assigned to ${ca.name}',
      subtitle: 'Just now',
    ));
    tickets.refresh(); // triggers all Obx listeners
  }

  // CA updates ticket status — client sees the change
  void updateTicketStatus(String ticketId, TicketStatus newStatus) {
    final idx = tickets.indexWhere((t) => t.id == ticketId);
    if (idx == -1) return;
    final t = tickets[idx];
    t.status = newStatus;
    t.activities.add(TicketActivity(
      title: 'Status Updated: ${newStatus.label}',
      subtitle: 'Just now',
    ));
    tickets.refresh();
  }

  // Document approve/reject — ticket detail updates live
  void updateDocumentStatus(String ticketId, String docId, String status) {
    final t = tickets.firstWhereOrNull((t) => t.id == ticketId);
    if (t == null) return;
    final doc = t.documents.firstWhereOrNull((d) => d.id == docId);
    if (doc == null) return;
    doc.status = status;
    tickets.refresh();
  }

  // Stats computed live from data
  int get totalActiveTickets =>
      tickets.where((t) => t.status != TicketStatus.closed && t.status != TicketStatus.filed).length;

  int get unassignedCount => unassignedTickets().length;

  int get filedCount => tickets.where((t) => t.status == TicketStatus.filed).length;

  double get totalRevenue => transactions
      .where((t) => t.status == 'SUCCESS')
      .fold(0.0, (sum, t) => sum + t.amount);
}
