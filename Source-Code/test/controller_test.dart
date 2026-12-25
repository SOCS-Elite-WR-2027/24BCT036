import 'package:flutter_test/flutter_test.dart';
import 'package:playgroundlens/data/seed_data.dart';
import 'package:playgroundlens/models/checklist_entry.dart';
import 'package:playgroundlens/models/damage_photo.dart';
import 'package:playgroundlens/models/enums.dart';
import 'package:playgroundlens/models/inspection_record.dart';
import 'package:playgroundlens/models/repair_request.dart';
import 'package:playgroundlens/state/app_controller.dart';

void main() {
  test('seed data provides sites, equipment, inspections, repairs and photos', () {
    final controller = AppController();
    expect(controller.sites, hasLength(2));
    expect(controller.equipment, hasLength(8));
    expect(controller.inspections, hasLength(2));
    expect(controller.repairs, hasLength(3));
    expect(controller.photos, hasLength(3));
    expect(controller.urgentRepairs, hasLength(2));
    expect(controller.openRepairCount, 3);
  });

  test('deriveRating follows worst checklist status', () {
    expect(
      deriveRating([ChecklistStatus.pass, ChecklistStatus.caution]),
      InspectionRating.needsAttention,
    );
    expect(
      deriveRating([ChecklistStatus.pass, ChecklistStatus.fail]),
      InspectionRating.unsafe,
    );
    expect(
      deriveRating([ChecklistStatus.pass, ChecklistStatus.na]),
      InspectionRating.safe,
    );
  });

  test('saveInspection updates equipment condition and site inspection date', () {
    final controller = AppController();
    final before = controller.inspections.length;
    final photo = DamagePhoto(
      id: 'photo_test',
      caption: 'Test crack',
      dataBase64: 'AAAA',
      capturedAt: DateTime(2026, 12, 25),
      equipmentId: 'eq_tower',
    );
    final id = controller.saveInspection(
      siteId: 'site_riverside',
      entries: [
        ChecklistEntry(
          id: 'ce_test',
          equipmentId: 'eq_tower',
          equipmentName: 'Tower Climber & Slide',
          prompt: 'No sharp edges',
          isCritical: true,
          status: ChecklistStatus.fail,
          note: 'Sharp bracket',
          photoIds: ['photo_test'],
        ),
      ],
      summaryNote: 'Tower failed',
      newPhotos: [photo],
    );

    expect(controller.inspections, hasLength(before + 1));
    final saved = controller.inspections.firstWhere((i) => i.id == id);
    expect(saved.overallRating, InspectionRating.unsafe);
    expect(saved.photos.map((p) => p.id), contains('photo_test'));
    expect(controller.equipmentById('eq_tower')?.lastCondition,
        ChecklistStatus.fail);
    expect(controller.siteFor('site_riverside')?.lastInspectedAt, isNotNull);
  });

  test('repair CRUD and theme preference notify listeners', () {
    final controller = AppController();
    var notifications = 0;
    controller.addListener(() => notifications++);

    controller.setTab(2);
    expect(controller.tabIndex, 2);
    controller.setThemePreference(ThemePreference.dark);
    expect(controller.themePreference, ThemePreference.dark);

    final repair = RepairRequest(
      id: 'rep_test',
      siteId: 'site_riverside',
      siteName: 'Riverside Play Park',
      equipmentId: 'eq_wall',
      equipmentName: 'Treehouse Climbing Wall',
      title: 'Replace hold',
      description: 'Cracked hold',
      severity: RepairSeverity.medium,
      status: RepairStatus.open,
      createdAt: DateTime(2026, 12, 25),
      updatedAt: DateTime(2026, 12, 25),
    );
    controller.saveRepair(repair);
    expect(controller.repairs.any((r) => r.id == 'rep_test'), isTrue);

    controller.updateRepairStatus('rep_test', RepairStatus.resolved);
    expect(
      controller.repairs.firstWhere((r) => r.id == 'rep_test').status,
      RepairStatus.resolved,
    );

    controller.deleteRepair('rep_test');
    expect(controller.repairs.any((r) => r.id == 'rep_test'), isFalse);

    controller.resetDemoData();
    expect(controller.repairs, hasLength(3));
    expect(controller.themePreference, ThemePreference.system);
    expect(notifications, greaterThan(4));
  });

  test('JSON round-trip keeps model fields intact', () {
    final photo = SeedData.photos().first;
    final decoded = DamagePhoto.fromJson(photo.toJson());
    expect(decoded.caption, photo.caption);
    expect(decoded.dataBase64, photo.dataBase64);
    expect(decoded.equipmentId, photo.equipmentId);

    final inspection = SeedData.inspections().first;
    final decodedInspection = InspectionRecord.fromJson(inspection.toJson());
    expect(decodedInspection.entries, hasLength(inspection.entries.length));
    expect(decodedInspection.overallRating, inspection.overallRating);
    expect(decodedInspection.photos, hasLength(inspection.photos.length));
  });
}
