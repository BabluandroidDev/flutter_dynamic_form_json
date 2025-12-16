import 'package:flutter/material.dart';

class ChildSectionWidget extends StatelessWidget {
  final Map<String, dynamic> child;

  const ChildSectionWidget({required this.child});

  @override
  Widget build(BuildContext context) {
    final fields = child['fields'] as List;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(child['childHeading'],
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        ...fields.map((f) {
          return Padding(padding: EdgeInsets.only(bottom: 16.0),child: TextFormField(
            decoration: InputDecoration(
              labelText: f['yourlabel'],
              border: const OutlineInputBorder(),
            ),
          ),);
        }),
        const SizedBox(height: 24),
      ],
    );
  }
}
