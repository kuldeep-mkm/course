import 'package:get/get.dart';
import '../views/splash_view.dart';
import '../views/login_view.dart';
import '../views/student/dashboard_view.dart';
import '../views/student/profile_view.dart';
import '../views/student/course_detail_view.dart';
import '../views/admin/admin_dashboard_view.dart';


part 'app_routes.dart';


class AppPages {
  static final pages = [
    GetPage(name: Routes.SPLASH, page: () => SplashView()),
    GetPage(name: Routes.LOGIN, page: () => LoginView()),
    GetPage(name: Routes.STUDENT_DASHBOARD, page: () => StudentDashboardView()),
    GetPage(name: Routes.STUDENT_PROFILE, page: () => StudentProfileView()),
    GetPage(name: Routes.COURSE_DETAIL, page: () => CourseDetailView()),
    GetPage(name: Routes.ADMIN_DASHBOARD, page: () => AdminDashboardView()),
  ];
}