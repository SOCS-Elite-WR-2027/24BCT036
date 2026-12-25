class DamagePhoto {
  const DamagePhoto({
    required this.id,
    required this.caption,
    required this.dataBase64,
    required this.capturedAt,
    this.equipmentId,
    this.sourceLabel = 'Camera',
  });

  final String id;
  final String caption;
  final String dataBase64;
  final DateTime capturedAt;
  final String? equipmentId;
  final String sourceLabel;

  bool get isSample => sourceLabel == 'Sample';

  DamagePhoto copyWith({
    String? caption,
    String? dataBase64,
    DateTime? capturedAt,
    String? equipmentId,
    String? sourceLabel,
  }) {
    return DamagePhoto(
      id: id,
      caption: caption ?? this.caption,
      dataBase64: dataBase64 ?? this.dataBase64,
      capturedAt: capturedAt ?? this.capturedAt,
      equipmentId: equipmentId ?? this.equipmentId,
      sourceLabel: sourceLabel ?? this.sourceLabel,
    );
  }

  factory DamagePhoto.fromJson(Map<String, dynamic> json) => DamagePhoto(
        id: json['id'] as String,
        caption: json['caption'] as String? ?? '',
        dataBase64: json['dataBase64'] as String? ?? '',
        capturedAt: DateTime.tryParse(json['capturedAt'] as String? ?? '') ??
            DateTime.now(),
        equipmentId: json['equipmentId'] as String?,
        sourceLabel: json['sourceLabel'] as String? ?? 'Camera',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'caption': caption,
        'dataBase64': dataBase64,
        'capturedAt': capturedAt.toIso8601String(),
        'equipmentId': equipmentId,
        'sourceLabel': sourceLabel,
      };
}
