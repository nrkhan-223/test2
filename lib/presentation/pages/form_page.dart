import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../domain/models/form_model.dart';
import '../controllers/form_controller.dart';
import '../widgets/field_widgets.dart';

class FormPage extends StatelessWidget {
  const FormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FormController>();
    return Obx(() {
      final form = controller.currentForm.value;
      if (form == null) return Scaffold(body: Center(child: Text('No form selected')));
      return Scaffold(
        appBar: AppBar(title: Text(form.formName)),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: form.sections.map((section) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(section.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                ...section.fields.map((field) => FieldRenderer(
                  field: field,
                  value: controller.formValues[field.key],
                  error: controller.errors[field.key],
                  onChanged: controller.updateFormValue,
                )),
                SizedBox(height: 16),
              ],
            )).toList(),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            if (controller.validateForm()) {
              controller.setSubmission(Submission(
                formId: form.id,
                formName: form.formName,
                values: controller.formValues.value,
              ));
              Get.toNamed('/submission');
            }
          },
          child: Icon(Icons.check),
        ),
      );
    });
  }
}