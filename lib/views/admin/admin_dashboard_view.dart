import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/admin_controller.dart';
import '../../controllers/student_controller.dart';
import '../../models/course_model.dart';


class AdminDashboardView extends StatelessWidget {
  final AdminController _admin = Get.find();
  final StudentController _student = Get.find();
  final TextEditingController _title = TextEditingController();
  final TextEditingController _desc = TextEditingController();
  final TextEditingController _url = TextEditingController();
  String _type = 'video';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin Dashboard')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(children: [
            TextField(controller: _title, decoration: InputDecoration(labelText: 'Title')),
            TextField(controller: _desc, decoration: InputDecoration(labelText: 'Description')),
            TextField(controller: _url, decoration: InputDecoration(labelText: 'Content URL')),
            DropdownButton<String>(value: _type, items: ['video','pdf','ppt','mcq'].map((e) => DropdownMenuItem(child: Text(e), value: e)).toList(), onChanged: (v) { if (v != null) _type = v; }),
            ElevatedButton(onPressed: () async {
              final course = Course(id: '', title: _title.text, description: _desc.text, contentType: _type, contentUrl: _url.text);
              await _admin.addCourse(course);
              _title.clear(); _desc.clear(); _url.clear();
              Get.snackbar('Added', 'Course added');
            }, child: Text('Add Course'))
          ]),
        ),
        Expanded(child: Obx(() {
          final courses = _student.courses;
          if (courses.isEmpty) return Center(child: Text('No courses'));
          return ListView.builder(itemCount: courses.length, itemBuilder: (_, i) {
            final c = courses[i];
            return ListTile(
              title: Text(c.title),
              subtitle: Text(c.description),
              trailing: IconButton(icon: Icon(Icons.delete), onPressed: () async { await _admin.deleteCourse(c.id); }),
            );
          });
        }))
      ]),
    );
  }
}