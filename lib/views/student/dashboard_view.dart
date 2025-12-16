import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/student_controller.dart';
import '../../controllers/auth_controller.dart';
import '../../routes/app_pages.dart';


class StudentDashboardView extends StatelessWidget {
  final StudentController _student = Get.find();
  final AuthController _auth = Get.find();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Student Dashboard'), actions: [
        IconButton(icon: Icon(Icons.person), onPressed: () => Get.toNamed(Routes.STUDENT_PROFILE)),
        IconButton(icon: Icon(Icons.logout), onPressed: () { _auth.signOut();
        Get.offNamed(Routes.SPLASH);
        }),
      ]),
      body: Obx(() {
        final courses = _student.courses;
        if (courses.isEmpty) return Center(child: Text('No courses available'));
        return ListView.builder(
          itemCount: courses.length,
          itemBuilder: (_, i) {
            final c = courses[i];
            return ListTile(
              title: Text(c.title),
              subtitle: Text(c.description),
              trailing: Text(c.contentType.toUpperCase()),
              onTap: () {
                Get.toNamed(Routes.COURSE_DETAIL, arguments: c);
              },
            );
          },
        );
      }),
    );
  }
}