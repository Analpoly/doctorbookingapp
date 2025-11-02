class Doctor {
  final int id;
  final String name;
  final String specialization;
  final double rating;
  final double latitude;
  final double longitude;
  final String clinicAddress;
  final double distanceKm;
  final String about;

  Doctor({
    required this.id,
    required this.name,
    required this.specialization,
    required this.rating,
    required this.latitude,
    required this.longitude,
    required this.clinicAddress,
    required this.distanceKm,
    required this.about,
  });

  factory Doctor.fromJson(Map<String, dynamic> j) => Doctor(
    id: j['id'],
    name: j['name'],
    specialization: j['specialization'],
    rating: (j['rating'] as num).toDouble(),
    latitude: (j['latitude'] as num).toDouble(),
    longitude: (j['longitude'] as num).toDouble(),
    clinicAddress: j['clinic_address'] ?? '',
    distanceKm: (j['distance_km'] as num).toDouble(),
    about: j['about'] ?? '',
  );
}
