import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/course_model.dart';


class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;


  Stream<List<Course>> streamCourses() {
    return _db.collection('courses').snapshots().map((snap) =>
        snap.docs.map((d) => Course.fromMap(d.id, d.data())).toList());
  }


  Future<void> addCourse(Course course) async {
    await _db.collection('courses').add(course.toMap());
  }


  Future<void> updateCourse(String id, Map<String, dynamic> data) async {
    await _db.collection('courses').doc(id).update(data);
  }


  Future<void> deleteCourse(String id) async {
    await _db.collection('courses').doc(id).delete();
  }
}