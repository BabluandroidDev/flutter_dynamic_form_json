import 'field_config.dart';

class ScreenConfig {
  final String menuID;
  final List<FieldConfig> fields;
  final List<dynamic> children;

  ScreenConfig({
    required this.menuID,
    required this.fields,
    required this.children,
  });

  factory ScreenConfig.fromJson(Map<String, dynamic> json) {
    return ScreenConfig(
      menuID: json['menuID'],
      fields: (json['fields'] as List)
          .map((e) => FieldConfig.fromJson(e))
          .toList(),
      children: json['child'] ?? [],
    );
  }
}
