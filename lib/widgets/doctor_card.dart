import 'package:flutter/material.dart';
import '../models/doctor.dart';

class DoctorCard extends StatelessWidget {
  final Doctor doctor;
  const DoctorCard({required this.doctor, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(doctor.name),
        subtitle: Text('${doctor.specialization} • ${doctor.clinicAddress}'),
        trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('${doctor.rating} ★'),
          Text('${doctor.distanceKm} km', style: const TextStyle(fontSize: 12))
        ]),
        onTap: () => Navigator.pushNamed(context, '/doctor-detail', arguments: doctor),
      ),
    );
  }
}
