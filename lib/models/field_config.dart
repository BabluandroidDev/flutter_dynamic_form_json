
class FieldConfig {
  final String fieldName;
  final String label;
  final String controlName;
  final bool isRequired;
  final bool isEditable;
  final String type;
  final String sectionHeader;
  final int sectionOrder;

  FieldConfig({
    required this.fieldName,
    required this.label,
    required this.controlName,
    required this.isRequired,
    required this.isEditable,
    required this.type,
    required this.sectionHeader,
    required this.sectionOrder,
  });

  factory FieldConfig.fromJson(Map<String, dynamic> json) {
    return FieldConfig(
      fieldName: json['fieldname'],
      label: json['yourlabel'],
      controlName: json['controlname'],
      isRequired: json['isRequired'] ?? false,
      isEditable: json['isEditable'] ?? true,
      type: json['type'] ?? 'string',
      sectionHeader: json['sectionHeader'] ?? '',
      sectionOrder: json['sectionOrder'] ?? 0,
    );
  }
}
