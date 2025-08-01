import 'package:get/get.dart';

import '../../data/repository/form_repository.dart';
import '../../domain/logic/form_validator.dart';
import '../../domain/models/form_model.dart';

class FormController extends GetxController {
  final FormRepository repository;
  final forms = <FormModel>[].obs;
  final currentForm = Rxn<FormModel>();
  final formValues = <String, dynamic>{}.obs;
  final errors = <String, String?>{}.obs;
  final submission = Rxn<Submission>();

  FormController(this.repository) {
    forms.addAll(repository.getForms());
  }

  void setCurrentForm(FormModel? form) {
    currentForm.value = form;
    formValues.clear();
    errors.clear();
    submission.value = null;
  }

  void updateFormValue(String key, dynamic value) {
    formValues[key] = value;
    final field = currentForm.value?.sections.expand((s) => s.fields).firstWhere((f) => f.key == key,);
    if (field != null) {
      errors[key] = FormValidator.validateField(field, value);
    }
  }

  bool validateForm() {
    errors.clear();
    bool isValid = true;
    currentForm.value?.sections.forEach((section) {
      section.fields.forEach((field) {
        if (field.properties.type != 'imageView' || !field.properties.multiImage!) {
          final error = FormValidator.validateField(field, formValues[field.key]);
          errors[field.key] = error;
          if (error != null) isValid = false;
        }
      });
    });
    return isValid;
  }

  void setSubmission(Submission submission) {
    this.submission.value = submission;
  }

  Future<void> saveSubmission() async {
    if (submission.value != null) {
      await repository.saveSubmission(submission.value!);
    }
  }
}
