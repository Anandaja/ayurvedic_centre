class Patient {
  final String id;
  final String name;
  final String phone;
  final String date;

  Patient({required this.id, required this.name, required this.phone, required this.date});

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      date: json['date_nd_time'] ?? '',
    );
  }
}
