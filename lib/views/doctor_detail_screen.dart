import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/doctor.dart';

class DoctorDetailScreen extends StatelessWidget {
  static const routeName = '/doctor-detail';
  const DoctorDetailScreen({super.key});

  Future<void> _openMaps(double lat, double lng) async {
    final uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final doctor = ModalRoute.of(context)!.settings.arguments as Doctor;
    final initial = CameraPosition(target: LatLng(doctor.latitude, doctor.longitude), zoom: 15);

    return Scaffold(
      appBar: AppBar(title: Text(doctor.name,style: TextStyle(color: Colors.white70),), backgroundColor: Colors.indigo),
      body: ListView(
        children: [
          SizedBox(
            height: 250,
            child: GoogleMap(
              initialCameraPosition: initial,
              markers: {
                Marker(
                  markerId: MarkerId('${doctor.id}'),
                  position: LatLng(doctor.latitude, doctor.longitude),
                )
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(doctor.specialization,
                      style:
                          const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('⭐ ${doctor.rating}', style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 8),
                  Text('🏥 ${doctor.clinicAddress}', style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _openMaps(doctor.latitude, doctor.longitude),
                          icon: const Icon(Icons.map),
                          label: const Text('Open in Maps'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              Navigator.pushNamed(context, '/booking', arguments: doctor),
                          icon: const Icon(Icons.calendar_month),
                          label: const Text('Book Now'),
                        ),
                      ),
                    ],
                  ),
                ]),
              ),
            ),
          )
        ],
      ),
    );
  }
}
