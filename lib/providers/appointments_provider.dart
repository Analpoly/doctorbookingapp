import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/appointment.dart';
import '../services/local_storage_service.dart';

class AppointmentsProvider extends ChangeNotifier {
  List<Appointment> _appointments = [];
  List<Appointment> get appointments => _appointments;

  AppointmentsProvider() {
    load();
  }

  Future<void> load() async {
    _appointments = LocalStorageService.getAllAppointments();
    notifyListeners();
  }

  Future<void> addAppointment(Appointment a) async {
    await LocalStorageService.saveAppointment(a);
    _appointments.add(a);
    notifyListeners();
  }

  Future<void> cancelAppointment(String id) async {
    await LocalStorageService.deleteAppointment(id);
    _appointments.removeWhere((a) => a.id == id);
    notifyListeners();
  }

  Appointment createAndSave({
    required int doctorId,
    required String doctorName,
    required String patientName,
    required String phone,
    required DateTime dateTime,
    String? note,
  }) {
    final id = const Uuid().v4();
    final a = Appointment(
      id: id,
      doctorId: doctorId,
      doctorName: doctorName,
      patientName: patientName,
      phone: phone,
      dateTime: dateTime,
      note: note,
    );
    addAppointment(a);
    return a;
  }
}
