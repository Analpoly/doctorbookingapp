import 'package:flutter/material.dart';
import '../models/doctor.dart';
import '../services/api_service.dart';

class DoctorsProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  List<Doctor> _doctors = [];
  List<Doctor> get doctors => _doctors;

  bool _loading = false;
  bool get loading => _loading;

  Future<void> loadDoctors() async {
    _loading = true; notifyListeners();
    try {
      _doctors = await _api.fetchDoctors();
    } finally {
      _loading = false; notifyListeners();
    }
  }

  List<Doctor> search(String q) {
    final lq = q.toLowerCase();
    return _doctors.where((d) => d.name.toLowerCase().contains(lq) || d.specialization.toLowerCase().contains(lq)).toList();
  }

  List<Doctor> filterByRating(double minRating) {
    return _doctors.where((d) => d.rating >= minRating).toList();
  }

  Doctor? getById(int id) => _doctors.firstWhere((d) => d.id == id, orElse: () => throw Exception('Not found'));
}
