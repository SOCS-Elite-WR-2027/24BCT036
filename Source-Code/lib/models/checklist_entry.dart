import 'enums.dart';

class ChecklistEntry {
  const ChecklistEntry({
    required this.id,
    required this.equipmentId,
    required this.equipmentName,
    required this.prompt,
    required this.isCritical,
    required this.status,
    this.note = '',
    this.photoIds = const [],
  });

  final String id;
  final String equipmentId;
  final String equipmentName;
  final String prompt;
  final bool isCritical;
  final ChecklistStatus status;
  final String note;
  final List<String> photoIds;

  ChecklistEntry copyWith({
    ChecklistStatus? status,
    String? note,
    List<String>? photoIds,
  }) {
    return ChecklistEntry(
      id: id,
      equipmentId: equipmentId,
      equipmentName: equipmentName,
      prompt: prompt,
      isCritical: isCritical,
      status: status ?? this.status,
      note: note ?? this.note,
      photoIds: photoIds ?? this.photoIds,
    );
  }

  factory ChecklistEntry.fromJson(Map<String, dynamic> json) => ChecklistEntry(
        id: json['id'] as String,
        equipmentId: json['equipmentId'] as String? ?? '',
        equipmentName: json['equipmentName'] as String? ?? '',
        prompt: json['prompt'] as String,
        isCritical: json['isCritical'] as bool? ?? false,
        status: ChecklistStatus.fromJson(json['status'] as String? ?? 'pass'),
        note: json['note'] as String? ?? '',
        photoIds: (json['photoIds'] as List<dynamic>? ?? []).cast<String>(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'equipmentId': equipmentId,
        'equipmentName': equipmentName,
        'prompt': prompt,
        'isCritical': isCritical,
        'status': status.name,
        'note': note,
        'photoIds': photoIds,
      };
}
