class DashboardStats {
  final int totalActiveTickets;
  final double totalRevenue;
  final int unassignedRequests;
  final double caPerformance;

  DashboardStats({
    required this.totalActiveTickets,
    required this.totalRevenue,
    required this.unassignedRequests,
    required this.caPerformance,
  });
}

class TransactionModel {
  final String id;
  final String clientName;
  final double amount;
  final String status;
  final String date;

  TransactionModel({
    required this.id,
    required this.clientName,
    required this.amount,
    required this.status,
    required this.date,
  });
}

class AssignmentRequest {
  final String ticketId;
  final String type;
  final String description;
  final String timeAgo;

  AssignmentRequest({
    required this.ticketId,
    required this.type,
    required this.description,
    required this.timeAgo,
  });
}

class GlobalActivityItem {
  final String message;
  final String subMessage;
  final String timeAgo;
  final ActivityType type;

  GlobalActivityItem({
    required this.message,
    required this.subMessage,
    required this.timeAgo,
    required this.type,
  });
}

enum ActivityType { document, client, alert }

class ClientPortfolioItem {
  final String initials;
  final String name;
  final String panTin;
  final String returnType;
  final String status;
  final String action;

  ClientPortfolioItem({
    required this.initials,
    required this.name,
    required this.panTin,
    required this.returnType,
    required this.status,
    required this.action,
  });
}

class AlertItem {
  final String title;
  final String subtitle;
  final String timeAgo;
  final AlertType type;

  AlertItem({
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.type,
  });
}

enum AlertType { document, message, compliance }

class FilingStep {
  final String label;
  final String date;
  final StepStatus status;

  FilingStep({
    required this.label,
    required this.date,
    required this.status,
  });
}

enum StepStatus { completed, active, pending }

class PendingDocument {
  final String name;
  final String description;
  final bool uploaded;

  PendingDocument({
    required this.name,
    required this.description,
    required this.uploaded,
  });
}
