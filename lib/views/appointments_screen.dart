import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/appointments_provider.dart';
import 'package:intl/intl.dart';

class AppointmentsScreen extends StatelessWidget {
  static const routeName = '/appointments';
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<AppointmentsProvider>(context);
    final list = prov.appointments;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments',style: TextStyle(color: Colors.white70),),
        backgroundColor: Colors.indigo,
        elevation: 3,
      ),
      body: list.isEmpty
          ? const Center(
              child: Text(
                'No appointments yet',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(12.0),
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (ctx, i) {
                  final a = list[i];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            a.doctorName,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${a.patientName} • ${DateFormat.yMMMd().add_jm().format(a.dateTime)}',
                            style: const TextStyle(color: Colors.black87),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.indigo,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  onPressed: () async {
                                    final yes = await showDialog<bool>(
                                      context: context,
                                      builder: (_) => AlertDialog(
                                        title: const Text('Cancel appointment?'),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context, false),
                                            child: const Text('No'),
                                          ),
                                          ElevatedButton(
                                            onPressed: () =>
                                                Navigator.pop(context, true),
                                            child: const Text('Yes'),
                                          ),
                                        ],
                                      ),
                                    );
                                    if (yes == true) {
                                      await prov.cancelAppointment(a.id);
                                    }
                                  },
                                  icon: const Icon(Icons.cancel_outlined,color: Colors.white70,),
                                  label: const Text('Cancel',style: TextStyle(color: Colors.white70),),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
// j