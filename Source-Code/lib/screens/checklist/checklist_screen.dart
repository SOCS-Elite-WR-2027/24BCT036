import 'package:material_ui/material_ui.dart';

import '../../core/theme/safety_colors.dart';
import '../../data/seed_data.dart';
import '../../models/checklist_entry.dart';
import '../../models/damage_photo.dart';
import '../../models/equipment_item.dart';
import '../../models/enums.dart';
import '../../state/app_controller.dart';
import '../../state/app_scope.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/photo_thumbnail_strip.dart';
import '../../widgets/section_header.dart';
import '../../widgets/status_badge.dart';

class _PromptDraft {
  const _PromptDraft({
    required this.id,
    required this.prompt,
    required this.isCritical,
    required this.status,
    this.note = '',
    this.photoIds = const [],
  });

  final String id;
  final String prompt;
  final bool isCritical;
  final ChecklistStatus status;
  final String note;
  final List<String> photoIds;
}

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  late String _siteId;
  late String _equipmentId;
  final List<_PromptDraft> _drafts = [];
  final Map<String, TextEditingController> _noteControllers = {};
  final TextEditingController _summaryController = TextEditingController();
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    final controller = AppScope.of(context);
    _siteId = controller.sites.isEmpty ? '' : controller.sites.first.id;
    final items = controller.equipmentFor(_siteId);
    _equipmentId = _pickInitialEquipment(items);
    _rebuildDrafts(controller);
    _initialized = true;
  }

  @override
  void dispose() {
    for (final c in _noteControllers.values) {
      c.dispose();
    }
    _summaryController.dispose();
    super.dispose();
  }

  String _pickInitialEquipment(List<EquipmentItem> items) {
    if (items.isEmpty) return '';
    for (final status in [ChecklistStatus.fail, ChecklistStatus.caution]) {
      final match = items.firstWhere(
        (e) => e.lastCondition == status,
        orElse: () => items.first,
      );
      if (match.lastCondition == status) return match.id;
    }
    return items.first.id;
  }

  void _rebuildDrafts(AppController controller) {
    for (final c in _noteControllers.values) {
      c.dispose();
    }
    _noteControllers.clear();
    _drafts.clear();

    final item = controller.equipmentById(_equipmentId);
    if (item == null) return;
    final templates = SeedData.promptsFor(item.category);
    for (var i = 0; i < templates.length; i++) {
      final template = templates[i];
      final id = 'prompt_${item.id}_$i';
      var status = ChecklistStatus.pass;
      var note = '';
      var photoIds = <String>[];

      // Pre-fill a realistic in-progress draft for the demo swing set.
      if (item.id == 'eq_swing' && template.isCritical && i == 4) {
        status = ChecklistStatus.fail;
        note = 'Right chain has 3 frayed links near the seat.';
        photoIds = ['photo_chain'];
      } else if (item.id == 'eq_spiral' && template.isCritical && i == 4) {
        status = ChecklistStatus.caution;
        note = 'Hairline crack at lower exit.';
        photoIds = ['photo_slide'];
      }

      _drafts.add(
        _PromptDraft(
          id: id,
          prompt: template.prompt,
          isCritical: template.isCritical,
          status: status,
          note: note,
          photoIds: photoIds,
        ),
      );
      _noteControllers[id] = TextEditingController(text: note);
    }
  }

  void _selectSite(AppController controller, String? siteId) {
    if (siteId == null || siteId == _siteId) return;
    setState(() {
      _siteId = siteId;
      final items = controller.equipmentFor(siteId);
      _equipmentId = items.isEmpty ? '' : items.first.id;
      _rebuildDrafts(controller);
    });
  }

  void _selectEquipment(AppController controller, String equipmentId) {
    if (equipmentId == _equipmentId) return;
    setState(() {
      _equipmentId = equipmentId;
      _rebuildDrafts(controller);
    });
  }

  void _setStatus(int index, ChecklistStatus status) {
    setState(() {
      final draft = _drafts[index];
      _drafts[index] = _PromptDraft(
        id: draft.id,
        prompt: draft.prompt,
        isCritical: draft.isCritical,
        status: status,
        note: _noteControllers[draft.id]?.text ?? draft.note,
        photoIds: draft.photoIds,
      );
    });
  }

  void _saveInspection(AppController controller) {
    final item = controller.equipmentById(_equipmentId);
    if (item == null) return;
    final entries = <ChecklistEntry>[];
    for (var i = 0; i < _drafts.length; i++) {
      final draft = _drafts[i];
      entries.add(
        ChecklistEntry(
          id: draft.id,
          equipmentId: item.id,
          equipmentName: item.name,
          prompt: draft.prompt,
          isCritical: draft.isCritical,
          status: draft.status,
          note: (_noteControllers[draft.id]?.text ?? '').trim(),
          photoIds: draft.photoIds,
        ),
      );
    }
    controller.saveInspection(
      siteId: _siteId,
      entries: entries,
      summaryNote: _summaryController.text,
      newPhotos: const [],
    );
    _summaryController.clear();
    _rebuildDrafts(controller);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final safety = SafetyColors.of(context);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final sites = controller.sites;
        final items = controller.equipmentFor(_siteId);
        final selected = controller.equipmentById(_equipmentId);
        final rating = deriveRating(_drafts.map((d) => d.status));
        final unresolved = _drafts
            .where((d) => d.status == ChecklistStatus.fail || d.status == ChecklistStatus.caution)
            .length;

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(
                    title: 'Equipment inspection',
                    subtitle: 'Work through each safety check and record findings offline',
                  ),
                  if (sites.isEmpty)
                    const EmptyStateView(
                      icon: Icons.park_outlined,
                      title: 'No sites configured',
                      message: 'Restore demo data in Settings to begin inspecting.',
                    )
                  else ...[
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Playground site',
                                style: Theme.of(context).textTheme.labelLarge),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              initialValue: _siteId,
                              decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.park_outlined),
                              ),
                              items: [
                                for (final site in sites)
                                  DropdownMenuItem<String>(
                                    value: site.id,
                                    child: Text(site.name),
                                  ),
                              ],
                              onChanged: (value) =>
                                  _selectSite(controller, value),
                            ),
                            const SizedBox(height: 16),
                            Text('Select equipment',
                                style: Theme.of(context).textTheme.labelLarge),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (final item in items)
                                  ChoiceChip(
                                    avatar: Icon(item.category.icon, size: 16),
                                    label: Text(item.name),
                                    selected: item.id == _equipmentId,
                                    onSelected: (_) =>
                                        _selectEquipment(controller, item.id),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (selected != null) ...[
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .primaryContainer,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(selected.category.icon,
                                    color: Theme.of(context).colorScheme.primary),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      selected.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(fontWeight: FontWeight.w800),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      '${selected.category.label} · ${selected.notes}',
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              ChecklistStatusBadge(selected.lastCondition,
                                  compact: true),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Safety checklist',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w800)),
                                Text(
                                  '${_drafts.length} checks · $unresolved need attention',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          InspectionRatingBadge(rating, compact: true),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...List.generate(_drafts.length, (index) {
                        final draft = _drafts[index];
                        final photos = controller.photosFor(draft.photoIds);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _ChecklistPromptCard(
                            draft: draft,
                            noteController: _noteControllers[draft.id]!,
                            photos: photos,
                            safety: safety,
                            onStatusChanged: (status) => _setStatus(index, status),
                          ),
                        );
                      }),
                      const SizedBox(height: 8),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Inspector summary',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w700)),
                              const SizedBox(height: 8),
                              TextField(
                                controller: _summaryController,
                                minLines: 2,
                                maxLines: 4,
                                decoration: const InputDecoration(
                                  hintText:
                                      'Describe actions needed or equipment taken out of service...',
                                ),
                              ),
                              const SizedBox(height: 16),
                              FilledButton.icon(
                                onPressed: () => _saveInspection(controller),
                                icon: const Icon(Icons.save_outlined),
                                label: const Text('Save inspection'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ChecklistPromptCard extends StatelessWidget {
  const _ChecklistPromptCard({
    required this.draft,
    required this.noteController,
    required this.photos,
    required this.safety,
    required this.onStatusChanged,
  });

  final _PromptDraft draft;
  final TextEditingController noteController;
  final List<DamagePhoto> photos;
  final SafetyColors safety;
  final ValueChanged<ChecklistStatus> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    final showNote = draft.status == ChecklistStatus.fail ||
        draft.status == ChecklistStatus.caution;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    draft.prompt,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700, height: 1.35),
                  ),
                ),
                if (draft.isCritical) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: safety.failContainer,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'CRITICAL',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: safety.fail,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final status in ChecklistStatus.values)
                  ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 44),
                    child: ChoiceChip(
                      avatar: Icon(
                        switch (status) {
                          ChecklistStatus.pass => Icons.check_circle_outline,
                          ChecklistStatus.caution => Icons.warning_amber_rounded,
                          ChecklistStatus.fail => Icons.error_outline,
                          ChecklistStatus.na => Icons.remove_circle_outline,
                        },
                        size: 16,
                      ),
                      label: Text(status.label),
                      selected: draft.status == status,
                      selectedColor: switch (status) {
                        ChecklistStatus.pass => safety.passContainer,
                        ChecklistStatus.caution => safety.cautionContainer,
                        ChecklistStatus.fail => safety.failContainer,
                        ChecklistStatus.na => Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                      },
                      onSelected: (_) => onStatusChanged(status),
                    ),
                  ),
              ],
            ),
            if (showNote) ...[
              const SizedBox(height: 12),
              TextField(
                controller: noteController,
                decoration: InputDecoration(
                  hintText: 'Describe the issue for this check...',
                  prefixIcon: const Icon(Icons.notes_outlined),
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
            if (photos.isNotEmpty) ...[
              const SizedBox(height: 12),
              PhotoThumbnailStrip(photos: photos),
            ],
          ],
        ),
      ),
    );
  }
}
