import 'package:material_ui/material_ui.dart';

import '../../core/theme/safety_colors.dart';
import '../../core/utils/date_formatter.dart';
import '../../models/enums.dart';
import '../../models/equipment_item.dart';
import '../../models/inspection_record.dart';
import '../../models/repair_request.dart';
import '../../state/app_scope.dart';
import '../../widgets/kpi_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/status_badge.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final safety = SafetyColors.of(context);
    final scheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final inspections = controller.sortedInspections;
        final latest = inspections.isEmpty ? null : inspections.first;
        final urgent = controller.urgentRepairs;
        final inspectedEquipment = controller.equipment
            .where((e) => e.lastCondition != ChecklistStatus.na)
            .length;
        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _HeroBanner(
                    safety: safety,
                    scheme: scheme,
                    siteCount: controller.sites.length,
                    equipmentCount: controller.equipment.length,
                    latest: latest,
                    onInspect: () => controller.setTab(1),
                  ),
                  const SizedBox(height: 22),
                  const SectionHeader(
                    title: 'Safety at a glance',
                    subtitle: 'Live totals from your offline inspection records',
                  ),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 700 ? 4 : 2;
                      final cardWidth =
                          (constraints.maxWidth - 12 * (columns - 1)) / columns;
                      final cards = <Widget>[
                        KpiCard(
                          value: '$inspectedEquipment/${controller.equipment.length}',
                          label: 'Equipment checked',
                          subtitle: 'Across ${controller.sites.length} sites',
                          icon: Icons.inventory_2_outlined,
                          color: scheme.primary,
                          containerColor: scheme.primaryContainer,
                          onTap: () => controller.setTab(1),
                        ),
                        KpiCard(
                          value: '${controller.failedCheckCount}',
                          label: 'Failed checks',
                          subtitle: latest == null
                              ? 'No inspections yet'
                              : 'Latest: ${formatRelativeDay(latest.completedAt)}',
                          icon: Icons.dangerous_outlined,
                          color: safety.fail,
                          containerColor: safety.failContainer,
                          onTap: () => controller.setTab(3),
                        ),
                        KpiCard(
                          value: '${controller.openRepairCount}',
                          label: 'Open repairs',
                          subtitle: '${urgent.length} high / critical',
                          icon: Icons.build_circle_outlined,
                          color: safety.caution,
                          containerColor: safety.cautionContainer,
                          onTap: () => controller.setTab(2),
                        ),
                        KpiCard(
                          value: '${controller.photos.length}',
                          label: 'Damage photos',
                          subtitle: 'Stored on this device',
                          icon: Icons.photo_camera_outlined,
                          color: safety.info,
                          containerColor: safety.infoContainer,
                        ),
                      ];
                      return Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          for (final card in cards)
                            SizedBox(width: cardWidth, child: card),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  SectionHeader(
                    title: 'Urgent repair alerts',
                    subtitle: 'High and critical issues still awaiting resolution',
                    actionLabel: urgent.isEmpty ? null : 'View all',
                    onAction: () => controller.setTab(2),
                  ),
                  if (urgent.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Row(
                          children: [
                            Icon(Icons.verified_user_outlined, color: safety.pass),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Text('No urgent repair alerts right now.'),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ...urgent.take(3).map(
                          (repair) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _UrgentRepairTile(repair: repair),
                          ),
                        ),
                  const SizedBox(height: 14),
                  const SectionHeader(title: 'Quick actions'),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _QuickAction(
                        icon: Icons.fact_check_outlined,
                        label: 'Start inspection',
                        color: scheme.primary,
                        onPressed: () => controller.setTab(1),
                      ),
                      _QuickAction(
                        icon: Icons.add_task_outlined,
                        label: 'Log repair request',
                        color: safety.caution,
                        onPressed: () => controller.setTab(2),
                      ),
                      _QuickAction(
                        icon: Icons.history_outlined,
                        label: 'Inspection history',
                        color: safety.info,
                        onPressed: () => controller.setTab(3),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const SectionHeader(
                    title: 'Site health',
                    subtitle: 'Equipment condition by playground',
                  ),
                  ...controller.sites.map(
                    (site) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.park_outlined,
                                    color: scheme.primary, size: 20),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    site.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ),
                                Text(
                                  '${controller.equipmentFor(site.id).length} items',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            _SiteConditionBar(
                              items: controller.equipmentFor(site.id),
                              safety: safety,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const SectionHeader(title: 'Recent inspections'),
                  ...inspections.take(2).map(
                        (inspection) => Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 6),
                            leading: CircleAvatar(
                              backgroundColor: switch (inspection.overallRating) {
                                InspectionRating.safe => safety.passContainer,
                                InspectionRating.needsAttention =>
                                  safety.cautionContainer,
                                InspectionRating.unsafe => safety.failContainer,
                              },
                              child: Icon(
                                switch (inspection.overallRating) {
                                  InspectionRating.safe => Icons.check_rounded,
                                  InspectionRating.needsAttention =>
                                    Icons.warning_amber_rounded,
                                  InspectionRating.unsafe => Icons.dangerous_outlined,
                                },
                                color: switch (inspection.overallRating) {
                                  InspectionRating.safe => safety.pass,
                                  InspectionRating.needsAttention => safety.caution,
                                  InspectionRating.unsafe => safety.fail,
                                },
                              ),
                            ),
                            title: Text(inspection.siteName),
                            subtitle: Text(
                              '${formatDateTime(inspection.completedAt)} · '
                              '${inspection.checkedCount} checks · '
                              '${inspection.failedCount} failed',
                            ),
                            trailing: InspectionRatingBadge(
                              inspection.overallRating,
                              compact: true,
                            ),
                            onTap: () => controller.setTab(3),
                          ),
                        ),
                      ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.safety,
    required this.scheme,
    required this.siteCount,
    required this.equipmentCount,
    required this.latest,
    required this.onInspect,
  });

  final SafetyColors safety;
  final ColorScheme scheme;
  final int siteCount;
  final int equipmentCount;
  final InspectionRecord? latest;
  final VoidCallback onInspect;

  @override
  Widget build(BuildContext context) {
    final currentLatest = latest;
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          colors: [
            scheme.primary,
            Color.lerp(scheme.primary, scheme.tertiary, 0.45)!,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  'OFFLINE-FIRST SAFETY WORKSPACE',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const Spacer(),
              if (currentLatest != null)
                InspectionRatingBadge(currentLatest.overallRating, compact: true),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Keep every child safe on the playground',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  height: 1.2,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Track $siteCount sites and $equipmentCount pieces of equipment with checklists, damage photos and repair requests.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: scheme.primary,
                ),
                onPressed: onInspect,
                icon: const Icon(Icons.fact_check_rounded),
                label: const Text('New inspection'),
              ),
              if (currentLatest != null)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'Last inspection: ${formatDate(currentLatest.completedAt)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UrgentRepairTile extends StatelessWidget {
  const _UrgentRepairTile({required this.repair});

  final RepairRequest repair;

  @override
  Widget build(BuildContext context) {
    final safety = SafetyColors.of(context);
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: safety.failContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(Icons.warning_amber_rounded, color: safety.fail),
        ),
        title: Text(
          repair.title,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text('${repair.equipmentName} · ${repair.siteName}'),
        trailing: Wrap(
          spacing: 6,
          children: [
            RepairSeverityBadge(repair.severity, compact: true),
            RepairStatusBadge(repair.status, compact: true),
          ],
        ),
        onTap: () => AppScope.of(context).setTab(2),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18, color: color),
      label: Text(label),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      onPressed: onPressed,
    );
  }
}

class _SiteConditionBar extends StatelessWidget {
  const _SiteConditionBar({required this.items, required this.safety});

  final List<EquipmentItem> items;
  final SafetyColors safety;

  @override
  Widget build(BuildContext context) {
    final counts = {
      ChecklistStatus.pass: items.where((e) => e.lastCondition == ChecklistStatus.pass).length,
      ChecklistStatus.caution: items.where((e) => e.lastCondition == ChecklistStatus.caution).length,
      ChecklistStatus.fail: items.where((e) => e.lastCondition == ChecklistStatus.fail).length,
    };
    final total = items.isEmpty ? 1 : items.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 10,
            child: Row(
              children: [
                for (final entry in counts.entries)
                  if (entry.value > 0)
                    Expanded(
                      flex: entry.value,
                      child: Container(
                        color: switch (entry.key) {
                          ChecklistStatus.pass => safety.pass,
                          ChecklistStatus.caution => safety.caution,
                          ChecklistStatus.fail => safety.fail,
                          ChecklistStatus.na => Colors.grey,
                        },
                      ),
                    ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 14,
          children: [
            _LegendDot('Pass ${counts[ChecklistStatus.pass]}', safety.pass),
            _LegendDot('Caution ${counts[ChecklistStatus.caution]}', safety.caution),
            _LegendDot('Fail ${counts[ChecklistStatus.fail]}', safety.fail),
            Text('$total items', style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot(this.label, this.color);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
