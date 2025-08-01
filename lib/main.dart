import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:newjob/presentation/pages/form_list_page.dart';
import 'package:newjob/presentation/pages/form_page.dart';
import 'package:newjob/presentation/pages/submission_view_page.dart';

import 'data/repository/form_repository.dart';
import 'presentation/controllers/form_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    Get.put(FormController(FormRepositoryImpl()));
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => FormListPage()),
        GetPage(name: '/form', page: () => FormPage()),
        GetPage(name: '/submission', page: () => SubmissionViewPage()),
      ],
    );
  }
}


