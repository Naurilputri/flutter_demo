class CounselorModel {
  final String id;
  final String name;
  final String specialization;
  final String email;
  final String phone;
  final String photoUrl;
  final List<String> availableDays;
  final List<String> availableTimeSlots;

  CounselorModel({
    required this.id,
    required this.name,
    required this.specialization,
    required this.email,
    required this.phone,
    required this.photoUrl,
    required this.availableDays,
    required this.availableTimeSlots,
  });
}