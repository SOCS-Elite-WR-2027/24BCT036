import 'enums.dart';

class RepairRequest {
  const RepairRequest({
    required this.id,
    required this.siteId,
    required this.siteName,
    required this.equipmentId,
    required this.equipmentName,
    required this.title,
    required this.description,
    required this.severity,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.inspectionId,
    this.photoIds = const [],
    this.assignedTo,
  });

  final String id;
  final String siteId;
  final String siteName;
  final String equipmentId;
  final String equipmentName;
  final String? inspectionId;
  final String title;
  final String description;
  final RepairSeverity severity;
  final RepairStatus status;
  final List<String> photoIds;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? assignedTo;

  bool get isUrgent =>
      status != RepairStatus.resolved &&
      (severity == RepairSeverity.critical || severity == RepairSeverity.high);

  RepairRequest copyWith({
    String? title,
    String? description,
    RepairSeverity? severity,
    RepairStatus? status,
    List<String>? photoIds,
    DateTime? updatedAt,
    String? assignedTo,
    bool clearAssignedTo = false,
  }) {
    return RepairRequest(
      id: id,
      siteId: siteId,
      siteName: siteName,
      equipmentId: equipmentId,
      equipmentName: equipmentName,
      inspectionId: inspectionId,
      title: title ?? this.title,
      description: description ?? this.description,
      severity: severity ?? this.severity,
      status: status ?? this.status,
      photoIds: photoIds ?? this.photoIds,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      assignedTo: clearAssignedTo ? null : assignedTo ?? this.assignedTo,
    );
  }

  factory RepairRequest.fromJson(Map<String, dynamic> json) => RepairRequest(
        id: json['id'] as String,
        siteId: json['siteId'] as String? ?? '',
        siteName: json['siteName'] as String? ?? '',
        equipmentId: json['equipmentId'] as String? ?? '',
        equipmentName: json['equipmentName'] as String? ?? '',
        inspectionId: json['inspectionId'] as String?,
        title: json['title'] as String,
        description: json['description'] as String? ?? '',
        severity: RepairSeverity.fromJson(json['severity'] as String? ?? ''),
        status: RepairStatus.fromJson(json['status'] as String? ?? ''),
        photoIds: (json['photoIds'] as List<dynamic>? ?? []).cast<String>(),
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
        updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
            DateTime.now(),
        assignedTo: json['assignedTo'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'siteId': siteId,
        'siteName': siteName,
        'equipmentId': equipmentId,
        'equipmentName': equipmentName,
        'inspectionId': inspectionId,
        'title': title,
        'description': description,
        'severity': severity.name,
        'status': status.name,
        'photoIds': photoIds,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        'assignedTo': assignedTo,
      };
}
