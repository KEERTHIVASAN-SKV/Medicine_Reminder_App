class Medicine {
  int? id;
  String name;
  String dosage;
  String time;

  Medicine({
    this.id,
    required this.name,
    required this.dosage,
    required this.time,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'dosage': dosage,
      'time': time,
    };
  }

  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      id: map['id'],
      name: map['name'],
      dosage: map['dosage'],
      time: map['time'],
    );
  }
}