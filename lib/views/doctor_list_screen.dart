import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/doctors_provider.dart';
import '../widgets/doctor_card.dart';
import 'appointments_screen.dart';

class DoctorsListScreen extends StatefulWidget {
  static const routeName = '/doctors';
  const DoctorsListScreen({super.key});

  @override
  State<DoctorsListScreen> createState() => _DoctorsListScreenState();
}

class _DoctorsListScreenState extends State<DoctorsListScreen> {
  String _q = '';
  double _minRating = 0;

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<DoctorsProvider>(context, listen: false).loadDoctors());
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<DoctorsProvider>(context);
    final list = _q.isEmpty ? prov.doctors : prov.search(_q);
    final filtered =
        _minRating > 0 ? list.where((d) => d.rating >= _minRating).toList() : list;

    return Scaffold(
      appBar: AppBar(
        title:  Text('Find Your Doctor 🩺',style: TextStyle(color: Colors.white70),),
        backgroundColor: Colors.indigo,
      ),
      body: prov.loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search),
                            hintText: 'Search doctors...',
                            filled: true,
                            fillColor: Colors.grey[200],
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none),
                          ),
                          onChanged: (v) => setState(() => _q = v),
                        ),
                      ),
                      const SizedBox(width: 10),
                      DropdownButton<double>(
                        value: _minRating,
                        items: const [
                          DropdownMenuItem(value: 0, child: Text('All')),
                          DropdownMenuItem(value: 4, child: Text('4+')),
                          DropdownMenuItem(value: 4.5, child: Text('4.5+')),
                        ],
                        onChanged: (v) => setState(() => _minRating = v ?? 0),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (ctx, i) => DoctorCard(doctor: filtered[i]),
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const AppointmentsScreen()));
        },
        label: const Text("My Appointments",style: TextStyle(color: Colors.white70),),
        
        icon: const Icon(Icons.calendar_today,color: Colors.white70,),
        backgroundColor: Colors.indigo,
      ),
    );
  }
}
