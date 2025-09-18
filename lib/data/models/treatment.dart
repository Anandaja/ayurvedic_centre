class Treatment {
  final String id; final String name;
  Treatment({required this.id, required this.name});
  factory Treatment.fromJson(Map<String,dynamic> json) => Treatment(id: json['id'].toString(), name: json['title'] ?? json['name'] ?? '');
}
