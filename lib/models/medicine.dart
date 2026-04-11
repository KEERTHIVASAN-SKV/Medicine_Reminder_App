class Medicine {
  int? id;
  String name;
  String dosage;
  String time;
  int days;  

  Medicine({
    this.id,
    required this.name,
    required this.dosage,
    required this.time,
    required this.days,  
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'dosage': dosage,
      'time': time,
      'days': days,  
    };
  }

  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      id: map['id'],
      name: map['name'],
      dosage: map['dosage'],
      time: map['time'],
      days: map['days'],  
    );
  }
}