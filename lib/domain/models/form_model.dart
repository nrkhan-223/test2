class FormModel {
  final String formName;
  final int id;
  final List<Section> sections;

  FormModel({required this.formName, required this.id, required this.sections});

  factory FormModel.fromJson(Map<String, dynamic> json) {
    return FormModel(
      formName: json['formName'],
      id: json['id'],
      sections: (json['sections'] as List).map((s) => Section.fromJson(s)).toList(),
    );
  }
}

class Section {
  final String name;
  final String key;
  final List<Field> fields;

  Section({required this.name, required this.key, required this.fields});

  factory Section.fromJson(Map<String, dynamic> json) {
    return Section(
      name: json['name'],
      key: json['key'],
      fields: (json['fields'] as List).map((f) => Field.fromJson(f)).toList(),
    );
  }
}

class Field {
  final int id;
  final String key;
  final Properties properties;

  Field({required this.id, required this.key, required this.properties});

  factory Field.fromJson(Map<String, dynamic> json) {
    return Field(
      id: json['id'],
      key: json['key'],
      properties: Properties.fromJson(json['properties']),
    );
  }
}

class Properties {
  final String type;
  final String defaultValue;
  final String? hintText;
  final int? minLength;
  final int? maxLength;
  final String label;
  final String? listItems;
  final bool? multiSelect;
  final bool? multiImage;

  Properties({
    required this.type,
    required this.defaultValue,
    this.hintText,
    this.minLength,
    this.maxLength,
    required this.label,
    this.listItems,
    this.multiSelect,
    this.multiImage,
  });

  factory Properties.fromJson(Map<String, dynamic> json) {
    return Properties(
      type: json['type'],
      defaultValue: json['defaultValue'],
      hintText: json['hintText'],
      minLength: json['minLength'],
      maxLength: json['maxLength'],
      label: json['label'],
      listItems: json['listItems'],
      multiSelect: json['multiSelect'],
      multiImage: json['multiImage'],
    );
  }
}

class Submission {
  final int formId;
  final String formName;
  final Map<String, dynamic> values;

  Submission({required this.formId, required this.formName, required this.values});

  Map<String, dynamic> toJson() => {
    'formId': formId,
    'formName': formName,
    'values': values,
  };
}
