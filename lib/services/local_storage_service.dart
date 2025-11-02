import 'package:hive_flutter/hive_flutter.dart';
import '../models/appointment.dart';

class LocalStorageService {
  static const String appointmentsBox = 'appointmentsBox';
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(appointmentsBox);
  }

  static Future<void> saveAppointment(Appointment a) async {
    final box = Hive.box(appointmentsBox);
    await box.put(a.id, a.toJson());
  }

  static List<Appointment> getAllAppointments() {
    final box = Hive.box(appointmentsBox);
    return box.values.map((v) => Appointment.fromJson(Map<String, dynamic>.from(v))).toList();
  }

  static Future<void> deleteAppointment(String id) async {
    final box = Hive.box(appointmentsBox);
    await box.delete(id);
  }
}
