import 'package:flutter/foundation.dart';
import '../models/medicine.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

class MedicineProvider extends ChangeNotifier {
  List<Medicine> _medicines = [];
  final NotificationService _notificationService = NotificationService();

  List<Medicine> get medicines {
    // Sort by time
    final sorted = List<Medicine>.from(_medicines);
    sorted.sort((a, b) {
      final aMinutes = a.scheduledTime.hour * 60 + a.scheduledTime.minute;
      final bMinutes = b.scheduledTime.hour * 60 + b.scheduledTime.minute;
      return aMinutes.compareTo(bMinutes);
    });
    return sorted;
  }

  Future<void> loadMedicines() async {
    _medicines = StorageService.getAllMedicines();
    print('Loaded ${_medicines.length} medicines from storage');
    notifyListeners();
  }

  Future<void> addMedicine(Medicine medicine) async {
    try {
      print('Adding medicine: ${medicine.name}');
      await StorageService.addMedicine(medicine);
      _medicines.add(medicine);
      print('Medicine added. Total medicines: ${_medicines.length}');
      notifyListeners();
      
      // Schedule notification (don't block if it fails)
      try {
        await _notificationService.scheduleMedicineNotification(medicine);
        print('Notification scheduled for ${medicine.name}');
      } catch (e) {
        print('Failed to schedule notification: $e');
      }
    } catch (e) {
      print('Failed to add medicine: $e');
      rethrow;
    }
  }

  Future<void> deleteMedicine(String id) async {
    await StorageService.deleteMedicine(id);
    await _notificationService.cancelNotification(id);
    _medicines.removeWhere((medicine) => medicine.id == id);
    notifyListeners();
  }

  Future<void> updateMedicine(Medicine medicine) async {
    await StorageService.updateMedicine(medicine);
    await _notificationService.cancelNotification(medicine.id);
    await _notificationService.scheduleMedicineNotification(medicine);
    
    final index = _medicines.indexWhere((m) => m.id == medicine.id);
    if (index != -1) {
      _medicines[index] = medicine;
      notifyListeners();
    }
  }
}
