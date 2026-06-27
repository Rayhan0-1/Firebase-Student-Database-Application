
import 'package:cloud_firestore/cloud_firestore.dart';
import '../student_model.dart';

class FirestoreService {
  // Firestore instance
  final FirebaseFirestore _db = FirebaseFirestore.instance;


  final String _collection = 'students';


  Future<void> addStudent(StudentModel student) async {
    await _db.collection(_collection).add(student.toMap());
  }


  Stream<List<StudentModel>> getStudents() {
    return _db
        .collection(_collection)
        .orderBy('name')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return StudentModel.fromMap(doc.data(), doc.id);
      }).toList();
    });
  }
}