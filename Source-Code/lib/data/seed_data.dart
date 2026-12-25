import '../models/checklist_entry.dart';
import '../models/damage_photo.dart';
import '../models/enums.dart';
import '../models/equipment_item.dart';
import '../models/inspection_record.dart';
import '../models/playground_site.dart';
import '../models/repair_request.dart';

/// First-launch offline dataset so every screen is immediately useful.
class SeedData {
  static const samplePhotoFrayedChain = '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';
  static const samplePhotoSlideCrack = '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';
  static const samplePhotoLooseBolt = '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';

  static List<PlaygroundSite> sites() => [
        const PlaygroundSite(
          id: 'site_riverside',
          name: 'Riverside Play Park',
          location: '21 Oak Lane, Northbank',
          surfaceType: 'Rubber mulch',
          lastInspectedAt: null,
        ),
        const PlaygroundSite(
          id: 'site_maple',
          name: 'Maple Grove Schoolyard',
          location: 'Maple Grove Elementary',
          surfaceType: 'Poured-in-place rubber',
          lastInspectedAt: null,
        ),
      ];

  static List<EquipmentItem> equipment() => [
        const EquipmentItem(
          id: 'eq_tower',
          siteId: 'site_riverside',
          name: 'Tower Climber & Slide',
          category: EquipmentCategory.structure,
          notes: 'Wooden tower with metal ladder and 2.4 m slide.',
          lastCondition: ChecklistStatus.pass,
        ),
        const EquipmentItem(
          id: 'eq_swing',
          siteId: 'site_riverside',
          name: 'Double Swing Set',
          category: EquipmentCategory.swing,
          notes: 'Two belt swings on galvanized chain.',
          lastCondition: ChecklistStatus.fail,
        ),
        const EquipmentItem(
          id: 'eq_spiral',
          siteId: 'site_riverside',
          name: 'Spiral Slide',
          category: EquipmentCategory.slide,
          notes: 'Molded polyethylene spiral slide.',
          lastCondition: ChecklistStatus.caution,
        ),
        const EquipmentItem(
          id: 'eq_wall',
          siteId: 'site_riverside',
          name: 'Treehouse Climbing Wall',
          category: EquipmentCategory.climber,
          notes: 'Rock holds with safety net below.',
          lastCondition: ChecklistStatus.pass,
        ),
        const EquipmentItem(
          id: 'eq_seesaw',
          siteId: 'site_riverside',
          name: 'Spring Seesaw',
          category: EquipmentCategory.seesaw,
          notes: 'Two-seat spring seesaw near east path.',
          lastCondition: ChecklistStatus.caution,
        ),
        const EquipmentItem(
          id: 'eq_castle',
          siteId: 'site_maple',
          name: 'Adventure Castle',
          category: EquipmentCategory.structure,
          notes: 'Multi-level playset with bridge and handrails.',
          lastCondition: ChecklistStatus.caution,
        ),
        const EquipmentItem(
          id: 'eq_buckets',
          siteId: 'site_maple',
          name: 'Bucket Swing Bay',
          category: EquipmentCategory.swing,
          notes: 'Two toddler bucket swings, low frame.',
          lastCondition: ChecklistStatus.pass,
        ),
        const EquipmentItem(
          id: 'eq_surface',
          siteId: 'site_maple',
          name: 'Rubber Safety Surface',
          category: EquipmentCategory.surface,
          notes: 'Poured-in-place rubber under all equipment.',
          lastCondition: ChecklistStatus.pass,
        ),
      ];

  static List<DamagePhoto> photos() => [
        DamagePhoto(
          id: 'photo_chain',
          caption: 'Frayed links on right swing chain',
          dataBase64: samplePhotoFrayedChain,
          capturedAt: DateTime(2026, 12, 20, 10, 18),
          equipmentId: 'eq_swing',
          sourceLabel: 'Sample',
        ),
        DamagePhoto(
          id: 'photo_slide',
          caption: 'Hairline crack at spiral slide exit',
          dataBase64: samplePhotoSlideCrack,
          capturedAt: DateTime(2026, 12, 20, 10, 26),
          equipmentId: 'eq_spiral',
          sourceLabel: 'Sample',
        ),
        DamagePhoto(
          id: 'photo_bolt',
          caption: 'Loose handrail bolt on castle bridge',
          dataBase64: samplePhotoLooseBolt,
          capturedAt: DateTime(2026, 12, 14, 14, 5),
          equipmentId: 'eq_castle',
          sourceLabel: 'Sample',
        ),
      ];

  static List<InspectionRecord> inspections() => [
        InspectionRecord(
          id: 'insp_riverside_01',
          siteId: 'site_riverside',
          siteName: 'Riverside Play Park',
          inspectorName: 'Field Inspector',
          completedAt: DateTime(2026, 12, 20, 10, 32),
          overallRating: InspectionRating.unsafe,
          summaryNote:
              'Right swing chain is frayed; take the swing out of service until replaced. Slide crack to be monitored and filled.',
          entries: [
            ChecklistEntry(
              id: 'ce_r1',
              equipmentId: 'eq_tower',
              equipmentName: 'Tower Climber & Slide',
              prompt: 'All fasteners tight and no sharp edges',
              isCritical: true,
              status: ChecklistStatus.pass,
            ),
            ChecklistEntry(
              id: 'ce_r2',
              equipmentId: 'eq_swing',
              equipmentName: 'Double Swing Set',
              prompt: 'Chains, shackles and seats secure with no wear',
              isCritical: true,
              status: ChecklistStatus.fail,
              note: 'Right chain has 3 frayed links near the seat.',
              photoIds: ['photo_chain'],
            ),
            ChecklistEntry(
              id: 'ce_r3',
              equipmentId: 'eq_spiral',
              equipmentName: 'Spiral Slide',
              prompt: 'Slide bed smooth and free of cracks',
              isCritical: false,
              status: ChecklistStatus.caution,
              note: 'Hairline crack at lower exit.',
              photoIds: ['photo_slide'],
            ),
            ChecklistEntry(
              id: 'ce_r4',
              equipmentId: 'eq_wall',
              equipmentName: 'Treehouse Climbing Wall',
              prompt: 'Holds firm and impact surface intact',
              isCritical: true,
              status: ChecklistStatus.pass,
            ),
            ChecklistEntry(
              id: 'ce_r5',
              equipmentId: 'eq_seesaw',
              equipmentName: 'Spring Seesaw',
              prompt: 'Spring anchored and handles intact',
              isCritical: false,
              status: ChecklistStatus.caution,
              note: 'Slight wobble on left handle grip.',
            ),
          ],
          photos: photos().sublist(0, 2),
        ),
        InspectionRecord(
          id: 'insp_maple_01',
          siteId: 'site_maple',
          siteName: 'Maple Grove Schoolyard',
          inspectorName: 'Field Inspector',
          completedAt: DateTime(2026, 12, 14, 14, 12),
          overallRating: InspectionRating.needsAttention,
          summaryNote: 'One handrail bolt needs tightening; surface and swings are in good condition.',
          entries: [
            ChecklistEntry(
              id: 'ce_m1',
              equipmentId: 'eq_castle',
              equipmentName: 'Adventure Castle',
              prompt: 'Handrails and guardrails firmly anchored',
              isCritical: true,
              status: ChecklistStatus.caution,
              note: 'Loose bolt at bridge entry.',
              photoIds: ['photo_bolt'],
            ),
            ChecklistEntry(
              id: 'ce_m2',
              equipmentId: 'eq_buckets',
              equipmentName: 'Bucket Swing Bay',
              prompt: 'Suspension hardware and bucket seats intact',
              isCritical: true,
              status: ChecklistStatus.pass,
            ),
            ChecklistEntry(
              id: 'ce_m3',
              equipmentId: 'eq_surface',
              equipmentName: 'Rubber Safety Surface',
              prompt: 'Impact surface continuous with no lifting seams',
              isCritical: true,
              status: ChecklistStatus.pass,
            ),
          ],
          photos: [photos()[2]],
        ),
      ];

  static List<RepairRequest> repairs() => [
        RepairRequest(
          id: 'rep_chain',
          siteId: 'site_riverside',
          siteName: 'Riverside Play Park',
          equipmentId: 'eq_swing',
          equipmentName: 'Double Swing Set',
          inspectionId: 'insp_riverside_01',
          title: 'Replace frayed right swing chain',
          description:
              'Three links near the seat are frayed. Remove swing from service immediately and fit a new galvanized chain with shackle.',
          severity: RepairSeverity.critical,
          status: RepairStatus.open,
          photoIds: ['photo_chain'],
          createdAt: DateTime(2026, 12, 20, 10, 34),
          updatedAt: DateTime(2026, 12, 20, 10, 34),
          assignedTo: 'Parks Maintenance',
        ),
        RepairRequest(
          id: 'rep_slide',
          siteId: 'site_riverside',
          siteName: 'Riverside Play Park',
          equipmentId: 'eq_spiral',
          equipmentName: 'Spiral Slide',
          inspectionId: 'insp_riverside_01',
          title: 'Seal hairline crack at slide exit',
          description:
              'Sand and seal the lower bed crack to prevent water ingress and snagging.',
          severity: RepairSeverity.high,
          status: RepairStatus.inProgress,
          photoIds: ['photo_slide'],
          createdAt: DateTime(2026, 12, 20, 10, 36),
          updatedAt: DateTime(2026, 12, 22, 9, 10),
          assignedTo: 'PlaySafe Contractors',
        ),
        RepairRequest(
          id: 'rep_bolt',
          siteId: 'site_maple',
          siteName: 'Maple Grove Schoolyard',
          equipmentId: 'eq_castle',
          equipmentName: 'Adventure Castle',
          inspectionId: 'insp_maple_01',
          title: 'Tighten bridge handrail bolt',
          description: 'Tighten loose bolt and add nylon lock nut.',
          severity: RepairSeverity.medium,
          status: RepairStatus.open,
          photoIds: ['photo_bolt'],
          createdAt: DateTime(2026, 12, 14, 14, 20),
          updatedAt: DateTime(2026, 12, 14, 14, 20),
          assignedTo: 'School Facilities',
        ),
      ];

  /// Standard inspection prompts used when a new checklist is started.
  static List<({String prompt, bool isCritical})> promptsFor(
    EquipmentCategory category,
  ) {
    const common = [
      (prompt: 'No sharp edges, splinters or exposed pinch points', isCritical: true),
      (prompt: 'All bolts, brackets and anchors are secure', isCritical: true),
      (prompt: 'No rust, corrosion or structural cracking', isCritical: true),
      (prompt: 'Warning labels and age guidance are legible', isCritical: false),
    ];
    return switch (category) {
      EquipmentCategory.swing => [
          ...common,
          (prompt: 'Chains, ropes and shackles show no fraying', isCritical: true),
          (prompt: 'Seats and buckets are intact and properly hung', isCritical: true),
        ],
      EquipmentCategory.slide => [
          ...common,
          (prompt: 'Slide bed is smooth with no cracks or rough seams', isCritical: true),
          (prompt: 'Entry platform guardrails are complete', isCritical: true),
        ],
      EquipmentCategory.surface => [
          (prompt: 'Impact surface covers full fall zone', isCritical: true),
          (prompt: 'No holes, lifting seams or displaced mulch', isCritical: true),
          (prompt: 'Surface is free of debris and standing water', isCritical: false),
        ],
      _ => common,
    };
  }
}
