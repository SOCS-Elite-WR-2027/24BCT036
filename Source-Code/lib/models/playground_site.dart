class PlaygroundSite {
  const PlaygroundSite({
    required this.id,
    required this.name,
    required this.location,
    required this.surfaceType,
    required this.lastInspectedAt,
  });

  final String id;
  final String name;
  final String location;
  final String surfaceType;
  final DateTime? lastInspectedAt;

  PlaygroundSite copyWith({
    String? id,
    String? name,
    String? location,
    String? surfaceType,
    DateTime? lastInspectedAt,
    bool clearLastInspectedAt = false,
  }) {
    return PlaygroundSite(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      surfaceType: surfaceType ?? this.surfaceType,
      lastInspectedAt: clearLastInspectedAt ? null : lastInspectedAt ?? this.lastInspectedAt,
    );
  }

  factory PlaygroundSite.fromJson(Map<String, dynamic> json) => PlaygroundSite(
        id: json['id'] as String,
        name: json['name'] as String,
        location: json['location'] as String? ?? '',
        surfaceType: json['surfaceType'] as String? ?? '',
        lastInspectedAt: json['lastInspectedAt'] == null
            ? null
            : DateTime.tryParse(json['lastInspectedAt'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'location': location,
        'surfaceType': surfaceType,
        'lastInspectedAt': lastInspectedAt?.toIso8601String(),
      };
}
