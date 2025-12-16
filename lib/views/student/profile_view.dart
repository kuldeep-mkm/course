import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';


class StudentProfileView extends StatelessWidget {
  final AuthController _auth = Get.find();


  @override
  Widget build(BuildContext context) {
    final user = _auth.user;
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: user == null
          ? Center(child: Text('No user'))
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (user.photoURL != null) CircleAvatar(radius: 40, backgroundImage: NetworkImage(user.photoURL!)),
            SizedBox(height: 12),
            Text(user.displayName ?? '', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(user.email ?? ''),
          ],
        ),
      ),
    );
  }
}