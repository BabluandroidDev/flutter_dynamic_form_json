import 'package:flutter/material.dart';
import '../../services/mock_api_service.dart';
import '../../models/screen_config.dart';
import '../widgets/dynamic_field_widget.dart';
import '../widgets/child_section_widget.dart';

class DynamicFormScreen extends StatelessWidget {
  final _api = MockApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile Screen")),
      body: FutureBuilder<ScreenConfig>(
        future: _api.fetchFormConfig(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final config = snapshot.data!;
          final sections = <String, List>{};

          for (var field in config.fields) {
            sections.putIfAbsent(field.sectionHeader, () => []);
            sections[field.sectionHeader]!.add(field);
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ...sections.entries.map((section) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(section.key,
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      ...section.value
                          .map((f) => DynamicFieldWidget(field: f))
                          .toList(),
                      const SizedBox(height: 24),
                    ],
                  );
                }),
                ...config.children
                    .map((c) => ChildSectionWidget(child: c))
                    .toList(),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Submit"),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
