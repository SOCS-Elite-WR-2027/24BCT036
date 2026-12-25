import 'enums.dart';

class EquipmentItem {
  const EquipmentItem({
    required this.id,
    required this.siteId,
    required this.name,
    required this.category,
    required this.notes,
    required this.lastCondition,
  });

  final String id;
  final String siteId;
  final String name;
  final EquipmentCategory category;
  final String notes;
  final ChecklistStatus lastCondition;

  EquipmentItem copyWith({
    String? id,
    String? siteId,
    String? name,
    EquipmentCategory? category,
    String? notes,
    ChecklistStatus? lastCondition,
  }) {
    return EquipmentItem(
      id: id ?? this.id,
      siteId: siteId ?? this.siteId,
      name: name ?? this.name,
      category: category ?? this.category,
      notes: notes ?? this.notes,
      lastCondition: lastCondition ?? this.lastCondition,
    );
  }

  factory EquipmentItem.fromJson(Map<String, dynamic> json) => EquipmentItem(
        id: json['id'] as String,
        siteId: json['siteId'] as String,
        name: json['name'] as String,
        category: EquipmentCategory.fromJson(json['category'] as String? ?? 'other'),
        notes: json['notes'] as String? ?? '',
        lastCondition: ChecklistStatus.fromJson(json['lastCondition'] as String? ?? 'pass'),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'siteId': siteId,
        'name': name,
        'category': category.name,
        'notes': notes,
        'lastCondition': lastCondition.name,
      };
}
