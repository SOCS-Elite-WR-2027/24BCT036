import 'package:material_ui/material_ui.dart';

import '../core/utils/id_generator.dart';
import '../data/local_storage_service.dart';
import '../data/playground_repository.dart';
import '../data/seed_data.dart';
import '../models/checklist_entry.dart';
import '../models/damage_photo.dart';
import '../models/enums.dart';
import '../models/equipment_item.dart';
import '../models/inspection_record.dart';
import '../models/playground_site.dart';
import '../models/repair_request.dart';

/// Immutable snapshot of the offline playgroundlens dataset.
class PlaygroundState {
  const PlaygroundState({
    required this.sites,
    required this.equipment,
    required this.inspections,
    required this.repairs,
    required this.photos,
    this.themePreference = ThemePreference.system,
    this.inspectorName = 'Field Inspector',
  });

  final List<PlaygroundSite> sites;
  final List<EquipmentItem> equipment;
  final List<InspectionRecord> inspections;
  final List<RepairRequest> repairs;
  final List<DamagePhoto> photos;
  final ThemePreference themePreference;
  final String inspectorName;

  factory PlaygroundState.demo() => PlaygroundState(
        sites: SeedData.sites(),
        equipment: SeedData.equipment(),
        inspections: SeedData.inspections(),
        repairs: SeedData.repairs(),
        photos: SeedData.photos(),
      );

  PlaygroundState copyWith({
    List<PlaygroundSite>? sites,
    List<EquipmentItem>? equipment,
    List<InspectionRecord>? inspections,
    List<RepairRequest>? repairs,
    List<DamagePhoto>? photos,
    ThemePreference? themePreference,
    String? inspectorName,
  }) {
    return PlaygroundState(
      sites: sites ?? this.sites,
      equipment: equipment ?? this.equipment,
      inspections: inspections ?? this.inspections,
      repairs: repairs ?? this.repairs,
      photos: photos ?? this.photos,
      themePreference: themePreference ?? this.themePreference,
      inspectorName: inspectorName ?? this.inspectorName,
    );
  }
}

class AppController extends ChangeNotifier {
  AppController({PlaygroundState? initialState, this.repository})
      : _state = initialState ?? PlaygroundState.demo();

  PlaygroundState _state;
  final PlaygroundRepository? repository;
  int _tabIndex = 0;
  String? _statusMessage;
  int _statusRevision = 0;

  PlaygroundState get state => _state;
  int get tabIndex => _tabIndex;
  String? get statusMessage => _statusMessage;
  int get statusRevision => _statusRevision;

  List<PlaygroundSite> get sites => _state.sites;
  List<EquipmentItem> get equipment => _state.equipment;
  List<InspectionRecord> get inspections => _state.inspections;
  List<RepairRequest> get repairs => _state.repairs;
  List<DamagePhoto> get photos => _state.photos;
  ThemePreference get themePreference => _state.themePreference;
  String get inspectorName => _state.inspectorName;

  List<InspectionRecord> get sortedInspections => [..._state.inspections]
    ..sort((a, b) => b.completedAt.compareTo(a.completedAt));

  List<RepairRequest> get sortedRepairs => [..._state.repairs]
    ..sort((a, b) {
      final aDone = a.status == RepairStatus.resolved ? 1 : 0;
      final bDone = b.status == RepairStatus.resolved ? 1 : 0;
      if (aDone != bDone) return aDone.compareTo(bDone);
      final sev = b.severity.weight.compareTo(a.severity.weight);
      if (sev != 0) return sev;
      return b.updatedAt.compareTo(a.updatedAt);
    });

  List<RepairRequest> get urgentRepairs =>
      sortedRepairs.where((r) => r.isUrgent).toList();

  int get openRepairCount =>
      _state.repairs.where((r) => r.status != RepairStatus.resolved).length;

  int get failedCheckCount {
    if (sortedInspections.isEmpty) return 0;
    return sortedInspections.first.failedCount;
  }

  int get cautionCheckCount {
    if (sortedInspections.isEmpty) return 0;
    return sortedInspections.first.cautionCount;
  }

  List<EquipmentItem> equipmentFor(String siteId) =>
      _state.equipment.where((e) => e.siteId == siteId).toList();

  PlaygroundSite? siteFor(String siteId) =>
      _state.sites.firstWhere(
        (s) => s.id == siteId,
        orElse: () => const PlaygroundSite(
          id: '',
          name: 'Unknown site',
          location: '',
          surfaceType: '',
          lastInspectedAt: null,
        ),
      );

  EquipmentItem? equipmentById(String id) {
    for (final item in _state.equipment) {
      if (item.id == id) return item;
    }
    return null;
  }

  DamagePhoto? photoById(String id) {
    for (final photo in _state.photos) {
      if (photo.id == id) return photo;
    }
    return null;
  }

  List<DamagePhoto> photosFor(Iterable<String> ids) =>
      ids.map(photoById).whereType<DamagePhoto>().toList();

  List<RepairRequest> repairsForInspection(String inspectionId) =>
      _state.repairs.where((r) => r.inspectionId == inspectionId).toList();

  List<RepairRequest> repairsForEquipment(String equipmentId) =>
      _state.repairs.where((r) => r.equipmentId == equipmentId).toList();

  Future<void> initialize() async {
    final repo = repository;
    if (repo == null) return;
    final stored = await repo.load();
    if (stored != null) {
      _state = stored;
      notifyListeners();
    } else {
      await _persist();
    }
  }

  Future<void> _persist() async {
    final repo = repository;
    if (repo == null) return;
    try {
      await repo.save(_state);
    } on StorageSaveException catch (error) {
      _statusMessage = error.message;
      _statusRevision++;
      notifyListeners();
    }
  }

  void setTab(int index) {
    if (_tabIndex != index) {
      _tabIndex = index;
      notifyListeners();
    }
  }

  void setThemePreference(ThemePreference preference) {
    _state = _state.copyWith(themePreference: preference);
    _emit(message: 'Theme set to ${preference.label}');
  }

  void setInspectorName(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    _state = _state.copyWith(inspectorName: trimmed);
    _emit(message: 'Inspector name saved');
  }

  String addPhoto(DamagePhoto photo) {
    _state = _state.copyWith(photos: [..._state.photos, photo]);
    _emit();
    return photo.id;
  }

  String saveInspection({
    required String siteId,
    required List<ChecklistEntry> entries,
    required String summaryNote,
    required List<DamagePhoto> newPhotos,
    String? inspectorName,
  }) {
    final site = siteFor(siteId);
    final allPhotos = [..._state.photos, ...newPhotos];
    final rating = deriveRating(entries.map((e) => e.status));
    final now = DateTime.now();
    final record = InspectionRecord(
      id: generateId('insp'),
      siteId: siteId,
      siteName: site?.name ?? 'Unknown site',
      inspectorName: inspectorName?.trim().isEmpty ?? true
          ? _state.inspectorName
          : inspectorName!.trim(),
      completedAt: now,
      overallRating: rating,
      entries: entries,
      photos: allPhotos
          .where((p) => entries.any((e) => e.photoIds.contains(p.id)))
          .toList(),
      summaryNote: summaryNote.trim(),
    );

    final updatedEquipment = _state.equipment.map((item) {
      final itemEntries =
          entries.where((e) => e.equipmentId == item.id).toList();
      if (itemEntries.isEmpty) return item;
      final statuses = itemEntries.map((e) => e.status).toList();
      final condition = statuses.contains(ChecklistStatus.fail)
          ? ChecklistStatus.fail
          : statuses.contains(ChecklistStatus.caution)
              ? ChecklistStatus.caution
              : ChecklistStatus.pass;
      return item.copyWith(lastCondition: condition);
    }).toList();

    final updatedSites = _state.sites
        .map((s) => s.id == siteId ? s.copyWith(lastInspectedAt: now) : s)
        .toList();

    _state = _state.copyWith(
      sites: updatedSites,
      equipment: updatedEquipment,
      photos: allPhotos,
      inspections: [..._state.inspections, record],
    );
    _emit(message: 'Inspection saved (${rating.label})');
    return record.id;
  }

  String saveRepair(RepairRequest repair) {
    final existingIndex =
        _state.repairs.indexWhere((r) => r.id == repair.id);
    final now = DateTime.now();
    List<RepairRequest> next;
    if (existingIndex >= 0) {
      next = [
        for (var i = 0; i < _state.repairs.length; i++)
          i == existingIndex ? repair.copyWith(updatedAt: now) : _state.repairs[i],
      ];
    } else {
      next = [..._state.repairs, repair];
    }
    _state = _state.copyWith(repairs: next);
    _emit(message: existingIndex >= 0 ? 'Repair request updated' : 'Repair request created');
    return repair.id;
  }

  void updateRepairStatus(String id, RepairStatus status) {
    final index = _state.repairs.indexWhere((r) => r.id == id);
    if (index < 0) return;
    final next = [..._state.repairs];
    next[index] = next[index].copyWith(status: status, updatedAt: DateTime.now());
    _state = _state.copyWith(repairs: next);
    _emit(message: 'Repair marked ${status.label.toLowerCase()}');
  }

  void deleteRepair(String id) {
    _state = _state.copyWith(
      repairs: _state.repairs.where((r) => r.id != id).toList(),
    );
    _emit(message: 'Repair request deleted');
  }

  void resetDemoData() {
    _state = PlaygroundState.demo();
    _emit(message: 'Demo data restored');
  }

  void clearStatus() {
    _statusMessage = null;
    notifyListeners();
  }

  void _emit({String? message}) {
    _statusMessage = message;
    _statusRevision++;
    notifyListeners();
    _persist();
  }
}
