import 'package:control_dentista/features/patients/data/patient_local_data_source.dart';
import 'package:control_dentista/features/patients/data/patient_repository.dart';
import 'package:control_dentista/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('allows adding a patient', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final repository = PatientRepository(PatientLocalDataSource(preferences));

    await tester.pumpWidget(ControlDentistaApp(patientRepository: repository));
    await tester.pumpAndSettle();

    expect(find.text('Todavia no hay pacientes'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_add_alt_1));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nombre completo'),
      'Ana Lopez',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Telefono'),
      '6141234567',
    );
    await tester.tap(find.text('Guardar paciente'));
    await tester.pumpAndSettle();

    expect(find.text('Ana Lopez'), findsOneWidget);
    expect(find.text('6141234567'), findsOneWidget);
  });
}
