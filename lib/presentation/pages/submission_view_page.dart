import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';

import '../controllers/form_controller.dart';

class SubmissionViewPage extends StatelessWidget {
  const SubmissionViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormController>();
    return Obx(() {
      final submission = controller.submission.value;
      if (submission == null) return Scaffold(body: Center(child: Text('No submission data')));
      return Scaffold(
        appBar: AppBar(title: Text('${submission.formName} Submission')),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: submission.values.entries.map((entry) {
              final field = controller.currentForm.value!.sections
                  .expand((s) => s.fields)
                  .firstWhere((f) => f.key == entry.key);
              dynamic value = entry.value;
              if (field.properties.type == 'dropDownList') {
                final items = jsonDecode(field.properties.listItems ?? '[]') as List;
                value = items.firstWhere((item) => item['value'].toString() == value, orElse: () => {'name': value})['name'];
              } else if (field.properties.type == 'checkBoxList') {
                final items = jsonDecode(field.properties.listItems ?? '[]') as List;
                value = (value as String).split(',').map((v) => items.firstWhere((item) => item['value'].toString() == v)['name']).join(', ');
              } else if (field.properties.type == 'imageView') {
                value = (value is List) ? value.map((img) => img['name']).join(', ') : value['name'] ?? 'No image';
              }
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: Text(field.properties.label, style: TextStyle(fontWeight: FontWeight.bold))),
                    Expanded(child: Text(value.toString())),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await controller.saveSubmission();
            Get.snackbar('Success', 'Submission saved');
            Get.offAllNamed('/');
            controller.setCurrentForm(null);
          },
          child: Icon(Icons.save),
        ),
      );
    });
  }
}