import 'package:get/get.dart';
import '../services/firebase_service.dart';
import '../models/course_model.dart';


class AdminController extends GetxController {
  final FirebaseService _service = FirebaseService();


  Future<void> addCourse(Course course) => _service.addCourse(course);
  Future<void> updateCourse(String id, Map<String, dynamic> data) => _service.updateCourse(id, data);
  Future<void> deleteCourse(String id) => _service.deleteCourse(id);
}