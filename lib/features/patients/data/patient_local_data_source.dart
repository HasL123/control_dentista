import 'dart:convert';

import 'package:control_dentista/features/patients/data/models/patient.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PatientLocalDataSource {
  PatientLocalDataSource(this._preferences);

  static const _patientsKey = 'patients';

  final SharedPreferences _preferences;

  List<Patient> getPatients() {
    final rawPatients = _preferences.getStringList(_patientsKey) ?? [];

    return rawPatients
        .map((rawPatient) => Patient.fromJson(
              jsonDecode(rawPatient) as Map<String, dynamic>,
            ))
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Future<void> savePatients(List<Patient> patients) {
    final encodedPatients = patients
        .map((patient) => jsonEncode(patient.toJson()))
        .toList(growable: false);

    return _preferences.setStringList(_patientsKey, encodedPatients);
  }
}
