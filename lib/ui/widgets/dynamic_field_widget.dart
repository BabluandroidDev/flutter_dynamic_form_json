import 'package:flutter/material.dart';
import '../../models/field_config.dart';

class DynamicFieldWidget extends StatelessWidget {
  final FieldConfig field;

  const DynamicFieldWidget({required this.field});

  @override
  Widget build(BuildContext context) {
    if (!field.isEditable) return const SizedBox.shrink();

    if (field.controlName == 'dropdown') {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: field.label,
          border: const OutlineInputBorder(),
        ),
        items: const [
          DropdownMenuItem(value: '1', child: Text('Option 1')),
          DropdownMenuItem(value: '2', child: Text('Option 2')),
        ],
        onChanged: (_) {},
      ),
      );
    }

    return Padding(padding: const EdgeInsets.only(bottom: 16.0),child: TextFormField(
      decoration: InputDecoration(
        labelText: field.label,
        border: const OutlineInputBorder(),
      ),
      keyboardType:
      field.type == 'number' ? TextInputType.number : TextInputType.text,
    ),);
  }
}
