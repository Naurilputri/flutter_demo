part of 'consultation_bloc.dart';

abstract class ConsultationState extends Equatable {
  const ConsultationState();

  @override
  List<Object?> get props => [];
}

class ConsultationInitial extends ConsultationState {}

class ConsultationLoading extends ConsultationState {}

class ConsultationsLoaded extends ConsultationState {
  final List<ConsultationModel> consultations;

  const ConsultationsLoaded({required this.consultations});

  @override
  List<Object?> get props => [consultations];
}

class CounselorsLoaded extends ConsultationState {
  final List<CounselorModel> counselors;

  const CounselorsLoaded({required this.counselors});

  @override
  List<Object?> get props => [counselors];
}

class CounselorSelected extends ConsultationState {
  final CounselorModel counselor;

  const CounselorSelected({required this.counselor});

  @override
  List<Object?> get props => [counselor];
}

class ConsultationCreated extends ConsultationState {}

class ConsultationError extends ConsultationState {
  final String message;

  const ConsultationError({required this.message});

  @override
  List<Object?> get props => [message];
}