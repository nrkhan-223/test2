import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:convert';

import '../../domain/models/form_model.dart';
import '../controllers/form_controller.dart';
class TextFieldWidget extends StatelessWidget {
  final Field field;
  final String? value;
  final Function(String, String) onChanged;

  const TextFieldWidget({required this.field, this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        initialValue: value ?? '',
        decoration: InputDecoration(
          labelText: field.properties.label,
          hintText: field.properties.hintText,
          border: OutlineInputBorder(),
        ),
        onChanged: (val) => onChanged(field.key, val),
      ),
    );
  }
}

class DropDownListWidget extends StatelessWidget {
  final Field field;
  final String? value;
  final Function(String, String) onChanged;

  const DropDownListWidget({required this.field, this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final items = jsonDecode(field.properties.listItems ?? '[]') as List;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DropdownButtonFormField<String>(
        value: value?.isNotEmpty == true ? value : null,
        decoration: InputDecoration(
          labelText: field.properties.label,
          hintText: field.properties.hintText,
          border: OutlineInputBorder(),
        ),
        items: items.map<DropdownMenuItem<String>>((item) {
          return DropdownMenuItem<String>(
            value: item['value'].toString(),
            child: Text(item['name']),
          );
        }).toList(),
        onChanged: (val) => onChanged(field.key, val ?? ''),
      ),
    );
  }
}

class CheckBoxListWidget extends StatelessWidget {
  final Field field;
  final String? value;
  final Function(String, String) onChanged;

  const CheckBoxListWidget({super.key, required this.field, this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final items = jsonDecode(field.properties.listItems ?? '[]') as List;
    final selectedValues = value?.split(',') ?? [];
    final controller = Get.find<FormController>();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(field.properties.label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ...items.map((item) =>

             CheckboxListTile(
              title: Text(item['name']),
              value: selectedValues.contains(item['value'].toString()),
              onChanged: (bool? checked) {
                if (checked == true) {
                  selectedValues.add(item['value'].toString());
                } else {
                  selectedValues.remove(item['value'].toString());
                }
                onChanged(field.key, selectedValues.join(','));
                controller.updateFormValue(field.key, selectedValues.join(','));
              },
            )

          ),
        ],
      ),
    );
  }
}

class YesNoFieldWidget extends StatelessWidget {
  final Field field;
  final String? value;
  final Function(String, String) onChanged;

  const YesNoFieldWidget({required this.field, this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(field.properties.label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Row(
            children: ['Yes', 'No', 'NA'].map((option) => Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Row(
                children: [
                  Radio<String>(
                    value: option,
                    groupValue: value,
                    onChanged: (val) => onChanged(field.key, val ?? ''),
                  ),
                  Text(option),
                ],
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
}

class ImageFieldWidget extends StatelessWidget {
  final Field field;
  final dynamic value;
  final Function(String, dynamic) onChanged;

  const ImageFieldWidget({required this.field, this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(field.properties.label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Row(
            children: [
              ElevatedButton(
                onPressed: () async {
                  final picker = ImagePicker();
                  if (field.properties.multiImage == true) {
                    final images = await picker.pickMultiImage();
                    if (images != null) {
                      final files = images.map((img) => {'name': img.name, 'path': img.path}).toList();
                      onChanged(field.key, files);
                    }
                  } else {
                    final image = await picker.pickImage(source: ImageSource.gallery);
                    if (image != null) {
                      onChanged(field.key, {'name': image.name, 'path': image.path});
                    }
                  }
                },
                child: Text('Gallery'),
              ),
              SizedBox(width: 8),
              ElevatedButton(
                onPressed: () async {
                  final picker = ImagePicker();
                  final image = await picker.pickImage(source: ImageSource.camera);
                  if (image != null) {
                    onChanged(field.key, field.properties.multiImage == true ? [{'name': image.name, 'path': image.path}] : {'name': image.name, 'path': image.path});
                  }
                },
                child: Text('Camera'),
              ),
            ],
          ),
          if (value != null) ...[
            SizedBox(height: 8),
            if (field.properties.multiImage == true)
              Wrap(
                children: (value as List).map((img) => Container(
                  margin: EdgeInsets.all(4),
                  child: Image.file(File(img['path']), width: 100, height: 100, fit: BoxFit.cover),
                )).toList(),
              )
            else
              Image.file(File(value['path']), width: 100, height: 100, fit: BoxFit.cover),
          ],
        ],
      ),
    );
  }
}

class FieldRenderer extends StatelessWidget {
  final Field field;
  final dynamic value;
  final String? error;
  final Function(String, dynamic) onChanged;

  const FieldRenderer({required this.field, this.value, this.error, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    Widget widget;
    switch (field.properties.type) {
      case 'text':
        widget = TextFieldWidget(field: field, value: value as String?, onChanged: onChanged);
        break;
      case 'dropDownList':
        widget = DropDownListWidget(field: field, value: value as String?, onChanged: onChanged);
        break;
      case 'checkBoxList':
        widget = CheckBoxListWidget(field: field, value: value as String?, onChanged: onChanged);
        break;
      case 'yesno':
        widget = YesNoFieldWidget(field: field, value: value as String?, onChanged: onChanged);
        break;
      case 'imageView':
        widget = ImageFieldWidget(field: field, value: value, onChanged: onChanged);
        break;
      default:
        widget = SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget,
        if (error != null) Padding(
          padding: const EdgeInsets.only(left: 8.0, top: 4.0),
          child: Text(error!, style: TextStyle(color: Colors.red, fontSize: 12)),
        ),
      ],
    );
  }
}