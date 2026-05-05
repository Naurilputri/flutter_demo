class ConsultationModel {
  final String id;
  final String studentName;
  final String studentNrp;
  final String counselorName;
  final DateTime date;
  final String timeSlot;
  final String topic;
  final String description;
  final ConsultationStatus status;
  final String? rejectionReason;
  final DateTime createdAt;

  ConsultationModel({
    required this.id,
    required this.studentName,
    required this.studentNrp,
    required this.counselorName,
    required this.date,
    required this.timeSlot,
    required this.topic,
    required this.description,
    required this.status,
    this.rejectionReason,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'studentName': studentName,
    'studentNrp': studentNrp,
    'counselorName': counselorName,
    'date': date.toIso8601String(),
    'timeSlot': timeSlot,
    'topic': topic,
    'description': description,
    'status': status.index,
    'rejectionReason': rejectionReason,
    'createdAt': createdAt.toIso8601String(),
  };

  factory ConsultationModel.fromJson(Map<String, dynamic> json) {
    return ConsultationModel(
      id: json['id'],
      studentName: json['studentName'],
      studentNrp: json['studentNrp'],
      counselorName: json['counselorName'],
      date: DateTime.parse(json['date']),
      timeSlot: json['timeSlot'],
      topic: json['topic'],
      description: json['description'],
      status: ConsultationStatus.values[json['status']],
      rejectionReason: json['rejectionReason'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

enum ConsultationStatus {
  pending,   // Menunggu
  approved,  // Disetujui
  rejected,  // Ditolak
  completed, // Selesai
  cancelled  // Dibatalkan
}

extension ConsultationStatusExtension on ConsultationStatus {
  String get displayName {
    switch (this) {
      case ConsultationStatus.pending:
        return 'Menunggu';
      case ConsultationStatus.approved:
        return 'Disetujui';
      case ConsultationStatus.rejected:
        return 'Ditolak';
      case ConsultationStatus.completed:
        return 'Selesai';
      case ConsultationStatus.cancelled:
        return 'Dibatalkan';
    }
  }

  Color get color {
    switch (this) {
      case ConsultationStatus.pending:
        return Colors.orange;
      case ConsultationStatus.approved:
        return Colors.green;
      case ConsultationStatus.rejected:
        return Colors.red;
      case ConsultationStatus.completed:
        return Colors.blue;
      case ConsultationStatus.cancelled:
        return Colors.grey;
    }
  }
}