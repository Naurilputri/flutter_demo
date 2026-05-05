part of 'consultation_bloc.dart';

abstract class ConsultationEvent extends Equatable {
  const ConsultationEvent();

  @override
  List<Object?> get props => [];
}

class LoadConsultations extends ConsultationEvent {
  final String studentNrp;
  final String? counselorName;

  const LoadConsultations({required this.studentNrp, this.counselorName});

  @override
  List<Object?> get props => [studentNrp, counselorName];
}

class CreateConsultation extends ConsultationEvent {
  final ConsultationModel consultation;

  const CreateConsultation({required this.consultation});

  @override
  List<Object?> get props => [consultation];
}

class UpdateConsultationStatus extends ConsultationEvent {
  final String consultationId;
  final ConsultationStatus status;
  final String? rejectionReason;

  const UpdateConsultationStatus({
    required this.consultationId,
    required this.status,
    this.rejectionReason,
  });

  @override
  List<Object?> get props => [consultationId, status, rejectionReason];
}

class LoadCounselors extends ConsultationEvent {}

class SelectCounselor extends ConsultationEvent {
  final CounselorModel counselor;

  const SelectCounselor({required this.counselor});

  @override
  List<Object?> get props => [counselor];
}