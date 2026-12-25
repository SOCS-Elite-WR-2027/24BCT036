import '../models/checklist_entry.dart';
import '../models/damage_photo.dart';
import '../models/enums.dart';
import '../models/equipment_item.dart';
import '../models/inspection_record.dart';
import '../models/playground_site.dart';
import '../models/repair_request.dart';
import '../state/app_controller.dart';
import 'local_storage_service.dart';

/// Maps the full PlaygroundLens state to/from one versioned JSON document.
class PlaygroundRepository {
  PlaygroundRepository(this.storage);

  final LocalStorageService storage;

  Future<PlaygroundState?> load() async {
    final json = storage.readState();
    if (json == null) return null;
    try {
      return stateFromJson(json);
    } catch (_) {
      // Corrupted payload: fall back to demo data and overwrite on next save.
      return null;
    }
  }

  Future<void> save(PlaygroundState state) =>
      storage.writeState(stateToJson(state));

  static Map<String, dynamic> stateToJson(PlaygroundState state) => {
        'version': 1,
        'themePreference': state.themePreference.name,
        'inspectorName': state.inspectorName,
        'sites': state.sites.map((e) => e.toJson()).toList(),
        'equipment': state.equipment.map((e) => e.toJson()).toList(),
        'inspections': state.inspections.map((e) => e.toJson()).toList(),
        'repairs': state.repairs.map((e) => e.toJson()).toList(),
        'photos': state.photos.map((e) => e.toJson()).toList(),
      };

  static PlaygroundState stateFromJson(Map<String, dynamic> json) {
    return PlaygroundState(
      themePreference: ThemePreference.fromJson(
        json['themePreference'] as String? ?? 'system',
      ),
      inspectorName: json['inspectorName'] as String? ?? 'Field Inspector',
      sites: (json['sites'] as List<dynamic>? ?? [])
          .map((e) => PlaygroundSite.fromJson(e as Map<String, dynamic>))
          .toList(),
      equipment: (json['equipment'] as List<dynamic>? ?? [])
          .map((e) => EquipmentItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      inspections: (json['inspections'] as List<dynamic>? ?? [])
          .map((e) => InspectionRecord.fromJson(e as Map<String, dynamic>))
          .toList(),
      repairs: (json['repairs'] as List<dynamic>? ?? [])
          .map((e) => RepairRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      photos: (json['photos'] as List<dynamic>? ?? [])
          .map((e) => DamagePhoto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  static List<ChecklistEntry> entriesFromJson(List<dynamic> raw) => raw
      .map((e) => ChecklistEntry.fromJson(e as Map<String, dynamic>))
      .toList();
}
