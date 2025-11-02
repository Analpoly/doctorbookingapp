import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/doctor.dart';

class ApiService {
  Future<List<Doctor>> fetchDoctors() async {
    final jsonStr = await rootBundle.loadString('assets/doctors.json');
    final List<dynamic> list = json.decode(jsonStr);
    return list.map((e) => Doctor.fromJson(e)).toList();
  }
}
