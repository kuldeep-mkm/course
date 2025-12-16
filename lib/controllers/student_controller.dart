import 'package:get/get.dart';
import '../models/course_model.dart';
import '../services/firebase_service.dart';


class StudentController extends GetxController {
  final FirebaseService _service = FirebaseService();
  final RxList<Course> courses = RxList<Course>([]);


  @override
  void onInit() {
    super.onInit();
    _service.streamCourses().listen((c) => courses.assignAll(c));
  }
}