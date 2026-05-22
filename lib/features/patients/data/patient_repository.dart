import 'package:control_dentista/features/patients/data/models/patient.dart';
import 'package:control_dentista/features/patients/data/patient_local_data_source.dart';

class PatientRepository {
  PatientRepository(this._localDataSource);

  final PatientLocalDataSource _localDataSource;

  Future<List<Patient>> getPatients() async {
    return _localDataSource.getPatients();
  }

  Future<List<Patient>> addPatient({
    required String name,
    String? phone,
    String? notes,
  }) async {
    final currentPatients = _localDataSource.getPatients();
    final patient = Patient(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name.trim(),
      phone: _cleanOptionalText(phone),
      notes: _cleanOptionalText(notes),
      createdAt: DateTime.now(),
    );
    final updatedPatients = [patient, ...currentPatients];

    await _localDataSource.savePatients(updatedPatients);
    return updatedPatients;
  }

  String? _cleanOptionalText(String? value) {
    final cleanValue = value?.trim();
    if (cleanValue == null || cleanValue.isEmpty) {
      return null;
    }

    return cleanValue;
  }
}
