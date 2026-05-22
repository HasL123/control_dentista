import 'package:control_dentista/features/patients/data/patient_repository.dart';
import 'package:control_dentista/features/patients/presentation/cubit/patients_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientsCubit extends Cubit<PatientsState> {
  PatientsCubit(this._repository) : super(const PatientsState());

  final PatientRepository _repository;

  Future<void> loadPatients() async {
    emit(state.copyWith(status: PatientsStatus.loading));

    try {
      final patients = await _repository.getPatients();
      emit(state.copyWith(
        status: PatientsStatus.loaded,
        patients: patients,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: PatientsStatus.failure,
        errorMessage: 'No pudimos cargar los pacientes.',
      ));
    }
  }

  Future<void> addPatient({
    required String name,
    String? phone,
    String? notes,
  }) async {
    if (name.trim().isEmpty) {
      emit(state.copyWith(
        status: PatientsStatus.failure,
        errorMessage: 'El nombre del paciente es obligatorio.',
      ));
      return;
    }

    emit(state.copyWith(status: PatientsStatus.saving));

    try {
      final patients = await _repository.addPatient(
        name: name,
        phone: phone,
        notes: notes,
      );
      emit(state.copyWith(
        status: PatientsStatus.loaded,
        patients: patients,
      ));
    } catch (_) {
      emit(state.copyWith(
        status: PatientsStatus.failure,
        errorMessage: 'No pudimos guardar el paciente.',
      ));
    }
  }
}
