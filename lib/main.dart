import 'package:control_dentista/features/patients/data/patient_local_data_source.dart';
import 'package:control_dentista/features/patients/data/patient_repository.dart';
import 'package:control_dentista/features/patients/presentation/cubit/patients_cubit.dart';
import 'package:control_dentista/features/patients/presentation/pages/patients_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = await SharedPreferences.getInstance();
  final patientRepository = PatientRepository(
    PatientLocalDataSource(preferences),
  );

  runApp(ControlDentistaApp(patientRepository: patientRepository));
}

class ControlDentistaApp extends StatelessWidget {
  const ControlDentistaApp({
    super.key,
    required this.patientRepository,
  });

  final PatientRepository patientRepository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: patientRepository,
      child: BlocProvider(
        create: (context) => PatientsCubit(
          context.read<PatientRepository>(),
        )..loadPatients(),
        child: MaterialApp(
          title: 'Control Dentista',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF0F766E),
            ),
            useMaterial3: true,
          ),
          home: const PatientsPage(),
        ),
      ),
    );
  }
}
