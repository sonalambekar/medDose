import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/storage_service.dart';
import 'services/notification_service.dart';
import 'providers/medicine_provider.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize storage
  await StorageService.initialize();
  
  // Initialize notifications
  await NotificationService().initialize();
  
  runApp(const MedDoseApp());
}

class MedDoseApp extends StatelessWidget {
  const MedDoseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MedicineProvider()..loadMedicines(),
      child: MaterialApp(
        title: 'MedDose',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.teal,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.teal,
            primary: Colors.teal,
            secondary: Colors.orange,
          ),
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.teal.shade50,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
