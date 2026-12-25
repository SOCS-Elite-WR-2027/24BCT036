import 'package:material_ui/material_ui.dart';

enum EquipmentCategory {
  structure('Play structure', Icons.account_tree_outlined),
  swing('Swings', Icons.toys_outlined),
  slide('Slides', Icons.slideshow_outlined),
  climber('Climbing', Icons.terrain_outlined),
  seesaw('Seesaw / spinner', Icons.directions_run),
  surface('Safety surface', Icons.grass_outlined),
  other('Other', Icons.category_outlined);

  const EquipmentCategory(this.label, this.icon);
  final String label;
  final IconData icon;

  static EquipmentCategory fromJson(String value) =>
      EquipmentCategory.values.firstWhere(
        (e) => e.name == value,
        orElse: () => EquipmentCategory.other,
      );
}

enum ChecklistStatus {
  pass('Pass'),
  caution('Caution'),
  fail('Fail'),
  na('N/A');

  const ChecklistStatus(this.label);
  final String label;

  static ChecklistStatus fromJson(String value) =>
      ChecklistStatus.values.firstWhere(
        (e) => e.name == value,
        orElse: () => ChecklistStatus.na,
      );
}

enum RepairSeverity {
  low('Low', 1),
  medium('Medium', 2),
  high('High', 3),
  critical('Critical', 4);

  const RepairSeverity(this.label, this.weight);
  final String label;
  final int weight;

  static RepairSeverity fromJson(String value) =>
      RepairSeverity.values.firstWhere(
        (e) => e.name == value,
        orElse: () => RepairSeverity.medium,
      );
}

enum RepairStatus {
  open('Open'),
  inProgress('In progress'),
  resolved('Resolved');

  const RepairStatus(this.label);
  final String label;

  static RepairStatus fromJson(String value) =>
      RepairStatus.values.firstWhere(
        (e) => e.name == value,
        orElse: () => RepairStatus.open,
      );
}

enum InspectionRating {
  safe('Safe'),
  needsAttention('Needs attention'),
  unsafe('Unsafe');

  const InspectionRating(this.label);
  final String label;

  static InspectionRating fromJson(String value) =>
      InspectionRating.values.firstWhere(
        (e) => e.name == value,
        orElse: () => InspectionRating.needsAttention,
      );
}

enum ThemePreference {
  system('System'),
  light('Light'),
  dark('Dark');

  const ThemePreference(this.label);
  final String label;

  ThemeMode get mode => switch (this) {
        ThemePreference.system => ThemeMode.system,
        ThemePreference.light => ThemeMode.light,
        ThemePreference.dark => ThemeMode.dark,
      };

  static ThemePreference fromJson(String value) =>
      ThemePreference.values.firstWhere(
        (e) => e.name == value,
        orElse: () => ThemePreference.system,
      );
}

InspectionRating deriveRating(Iterable<ChecklistStatus> statuses) {
  if (statuses.contains(ChecklistStatus.fail)) return InspectionRating.unsafe;
  if (statuses.contains(ChecklistStatus.caution)) {
    return InspectionRating.needsAttention;
  }
  return InspectionRating.safe;
}
