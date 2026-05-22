import 'package:control_dentista/features/patients/data/models/patient.dart';

enum PatientsStatus {
  initial,
  loading,
  loaded,
  saving,
  failure,
}

class PatientsState {
  const PatientsState({
    this.status = PatientsStatus.initial,
    this.patients = const [],
    this.errorMessage,
  });

  final PatientsStatus status;
  final List<Patient> patients;
  final String? errorMessage;

  PatientsState copyWith({
    PatientsStatus? status,
    List<Patient>? patients,
    String? errorMessage,
  }) {
    return PatientsState(
      status: status ?? this.status,
      patients: patients ?? this.patients,
      errorMessage: errorMessage,
    );
  }
}
