import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/form_controller.dart';

class FormListPage extends StatelessWidget {
  const FormListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormController>();
    return Scaffold(
      appBar: AppBar(title: Text('Available Forms')),
      body: Obx(() => ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: controller.forms.length,
        itemBuilder: (context, index) {
          final form = controller.forms[index];
          return Card(
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(form.formName),
              onTap: () {
                controller.setCurrentForm(form);
                Get.toNamed('/form');
              },
            ),
          );
        },
      )),
    );
  }
}
