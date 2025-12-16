import 'package:get/get.dart';
import 'controllers/auth_controller.dart';
import 'controllers/student_controller.dart';
import 'controllers/admin_controller.dart';


class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthController(), permanent: true);
    Get.put(StudentController());
    Get.put(AdminController());
  }
}