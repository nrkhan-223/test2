import '../models/form_model.dart';

class FormValidator {
  static String? validateField(Field field, dynamic value) {
    final properties = field.properties;
    if (properties.type == 'text') {
      final text = value as String? ?? '';
      if (properties.minLength != null && text.length < properties.minLength!) {
        return 'Must be at least ${properties.minLength} characters';
      }
      if (properties.maxLength != null && text.length > properties.maxLength!) {
        return 'Must be at most ${properties.maxLength} characters';
      }
    }
    if (['dropDownList', 'checkBoxList', 'yesno'].contains(properties.type) && (value == null || value == '')) {
      return 'This field is required';
    }
    return null;
  }
}