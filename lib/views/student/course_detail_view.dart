import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/course_model.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../widgets/mcq_widget.dart';


class CourseDetailView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Course c = Get.arguments as Course;


    return Scaffold(
      appBar: AppBar(title: Text(c.title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(c.description),
          SizedBox(height: 12),
          if (c.contentType == 'video')
            ElevatedButton(
              onPressed: () async {
                final url = c.contentUrl;
                if (await canLaunch(url)) await launch(url);
              },
              child: Text('Open Video'),
            ),
          if (c.contentType == 'pdf' || c.contentType == 'ppt')
            ElevatedButton(onPressed: () async { if (await canLaunch(c.contentUrl)) await launch(c.contentUrl); }, child: Text('Open Document')),
          if (c.contentType == 'mcq')
            Expanded(child: Center(child: Text('MCQ will be loaded from Firestore (implement per-course MCQ collection)'))),
        ]),
      ),
    );
  }
}