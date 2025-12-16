import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../routes/app_pages.dart';


class SplashView extends StatelessWidget {
  final AuthController _auth = Get.find();


  @override
  Widget build(BuildContext context) {
    Future.microtask(() async {
      await Future.delayed(Duration(seconds: 1));
      if (_auth.user != null) {
        if (_auth.userRole == 'admin') Get.offNamed(Routes.ADMIN_DASHBOARD);
        else Get.offNamed(Routes.STUDENT_DASHBOARD);
      } else {
        Get.offNamed(Routes.LOGIN);
      }
    });


    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}