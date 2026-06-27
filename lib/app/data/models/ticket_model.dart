class TicketModel {
  final String id;
  final String ticketNumber;
  final String clientName;
  final String status;
  final String pan;
  final String residentialStatus;
  final String employer;
  final double estimatedRefund;
  final String assessmentYear;

  TicketModel({
    required this.id,
    required this.ticketNumber,
    required this.clientName,
    required this.status,
    required this.pan,
    required this.residentialStatus,
    required this.employer,
    required this.estimatedRefund,
    required this.assessmentYear,
  });

  factory TicketModel.fromMap(Map<String, dynamic> map, String id) {
    return TicketModel(
      id: id,
      ticketNumber: map['ticketNumber'] ?? '',
      clientName: map['clientName'] ?? '',
      status: map['status'] ?? 'IN_PROGRESS',
      pan: map['pan'] ?? '',
      residentialStatus: map['residentialStatus'] ?? 'Resident Individual',
      employer: map['employer'] ?? '',
      estimatedRefund: (map['estimatedRefund'] ?? 0.0).toDouble(),
      assessmentYear: map['assessmentYear'] ?? '2024-25',
    );
  }
}

class DocumentModel {
  final String id;
  final String name;
  final String size;
  final String status; // OCR_READY, VERIFIED
  final String uploadedDate;
  final String fileType; // pdf, zip

  DocumentModel({
    required this.id,
    required this.name,
    required this.size,
    required this.status,
    required this.uploadedDate,
    required this.fileType,
  });

  factory DocumentModel.fromMap(Map<String, dynamic> map, String id) {
    return DocumentModel(
      id: id,
      name: map['name'] ?? '',
      size: map['size'] ?? '0 MB',
      status: map['status'] ?? 'PENDING',
      uploadedDate: map['uploadedDate'] ?? '',
      fileType: map['fileType'] ?? 'pdf',
    );
  }
}

class ActivityModel {
  final String title;
  final String subtitle;
  final bool isCompleted;

  ActivityModel({required this.title, required this.subtitle, required this.isCompleted});
}