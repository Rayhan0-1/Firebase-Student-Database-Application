class StudentModel {
  final String? id;
  final String name;
  final String roll;
  final String department;

  StudentModel({
    this.id,
    required this.name,
    required this.roll,
    required this.department,
  });

  factory StudentModel.fromMap(Map<String, dynamic> map, String docId) {
    return StudentModel(
      id: docId,
      name: map['name'] ?? '',
      roll: map['roll'] ?? '',
      department: map['department'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'roll': roll,
      'department': department,
    };
  }
}