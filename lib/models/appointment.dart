class Appointment {
  final String id;
  final int doctorId;
  final String doctorName;
  final String patientName;
  final String phone;
  final DateTime dateTime;
  final String? note;

  Appointment({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.patientName,
    required this.phone,
    required this.dateTime,
    this.note,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'doctorId': doctorId,
    'doctorName': doctorName,
    'patientName': patientName,
    'phone': phone,
    'dateTime': dateTime.toIso8601String(),
    'note': note,
  };

  factory Appointment.fromJson(Map<String, dynamic> j) => Appointment(
    id: j['id'],
    doctorId: j['doctorId'],
    doctorName: j['doctorName'],
    patientName: j['patientName'],
    phone: j['phone'],
    dateTime: DateTime.parse(j['dateTime']),
    note: j['note'],
  );
}
