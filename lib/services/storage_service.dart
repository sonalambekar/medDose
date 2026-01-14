import 'package:hive_flutter/hive_flutter.dart';
import '../models/medicine.dart';

class StorageService {
  static const String _boxName = 'medicines';
  static Box<Medicine>? _box;

  static Future<void> initialize() async {
    await Hive.initFlutter();
    Hive.registerAdapter(MedicineAdapter());
    _box = await Hive.openBox<Medicine>(_boxName);
  }

  static Box<Medicine> get box {
    if (_box == null || !_box!.isOpen) {
      throw Exception('Storage not initialized. Call initialize() first.');
    }
    return _box!;
  }

  static Future<void> addMedicine(Medicine medicine) async {
    await box.put(medicine.id, medicine);
  }

  static Future<void> deleteMedicine(String id) async {
    await box.delete(id);
  }

  static List<Medicine> getAllMedicines() {
    return box.values.toList();
  }

  static Future<void> updateMedicine(Medicine medicine) async {
    await box.put(medicine.id, medicine);
  }
}
