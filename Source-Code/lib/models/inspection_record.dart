import 'checklist_entry.dart';
import 'damage_photo.dart';
import 'enums.dart';

class InspectionRecord {
  const InspectionRecord({
    required this.id,
    required this.siteId,
    required this.siteName,
    required this.inspectorName,
    required this.completedAt,
    required this.overallRating,
    required this.entries,
    required this.photos,
    this.summaryNote = '',
  });

  final String id;
  final String siteId;
  final String siteName;
  final String inspectorName;
  final DateTime completedAt;
  final InspectionRating overallRating;
  final List<ChecklistEntry> entries;
  final List<DamagePhoto> photos;
  final String summaryNote;

  int get failedCount =>
      entries.where((e) => e.status == ChecklistStatus.fail).length;
  int get cautionCount =>
      entries.where((e) => e.status == ChecklistStatus.caution).length;
  int get passCount =>
      entries.where((e) => e.status == ChecklistStatus.pass).length;
  int get checkedCount =>
      entries.where((e) => e.status != ChecklistStatus.na).length;

  InspectionRecord copyWith({
    String? summaryNote,
    InspectionRating? overallRating,
    List<ChecklistEntry>? entries,
    List<DamagePhoto>? photos,
  }) {
    return InspectionRecord(
      id: id,
      siteId: siteId,
      siteName: siteName,
      inspectorName: inspectorName,
      completedAt: completedAt,
      overallRating: overallRating ?? this.overallRating,
      entries: entries ?? this.entries,
      photos: photos ?? this.photos,
      summaryNote: summaryNote ?? this.summaryNote,
    );
  }

  factory InspectionRecord.fromJson(Map<String, dynamic> json) =>
      InspectionRecord(
        id: json['id'] as String,
        siteId: json['siteId'] as String? ?? '',
        siteName: json['siteName'] as String? ?? '',
        inspectorName: json['inspectorName'] as String? ?? 'Inspector',
        completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
            DateTime.now(),
        overallRating: InspectionRating.fromJson(
          json['overallRating'] as String? ?? '',
        ),
        entries: (json['entries'] as List<dynamic>? ?? [])
            .map((e) => ChecklistEntry.fromJson(e as Map<String, dynamic>))
            .toList(),
        photos: (json['photos'] as List<dynamic>? ?? [])
            .map((e) => DamagePhoto.fromJson(e as Map<String, dynamic>))
            .toList(),
        summaryNote: json['summaryNote'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'siteId': siteId,
        'siteName': siteName,
        'inspectorName': inspectorName,
        'completedAt': completedAt.toIso8601String(),
        'overallRating': overallRating.name,
        'entries': entries.map((e) => e.toJson()).toList(),
        'photos': photos.map((e) => e.toJson()).toList(),
        'summaryNote': summaryNote,
      };
}
