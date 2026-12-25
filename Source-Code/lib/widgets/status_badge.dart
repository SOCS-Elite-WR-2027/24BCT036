import 'package:material_ui/material_ui.dart';

import '../core/theme/safety_colors.dart';
import '../models/enums.dart';

class _TintedBadge extends StatelessWidget {
  const _TintedBadge({
    required this.label,
    required this.color,
    required this.background,
    this.icon,
    this.compact = false,
  });

  final String label;
  final Color color;
  final Color background;
  final IconData? icon;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: compact ? 12 : 14, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class ChecklistStatusBadge extends StatelessWidget {
  const ChecklistStatusBadge(this.status, {super.key, this.compact = false});

  final ChecklistStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final safety = SafetyColors.of(context);
    return switch (status) {
      ChecklistStatus.pass => _TintedBadge(
          label: status.label,
          color: safety.pass,
          background: safety.passContainer,
          icon: Icons.check_circle_outline,
          compact: compact,
        ),
      ChecklistStatus.caution => _TintedBadge(
          label: status.label,
          color: safety.caution,
          background: safety.cautionContainer,
          icon: Icons.warning_amber_rounded,
          compact: compact,
        ),
      ChecklistStatus.fail => _TintedBadge(
          label: status.label,
          color: safety.fail,
          background: safety.failContainer,
          icon: Icons.error_outline,
          compact: compact,
        ),
      ChecklistStatus.na => _TintedBadge(
          label: status.label,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          background: Theme.of(context).colorScheme.surfaceContainerHighest,
          compact: compact,
        ),
    };
  }
}

class InspectionRatingBadge extends StatelessWidget {
  const InspectionRatingBadge(this.rating, {super.key, this.compact = false});

  final InspectionRating rating;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final safety = SafetyColors.of(context);
    return switch (rating) {
      InspectionRating.safe => _TintedBadge(
          label: rating.label,
          color: safety.pass,
          background: safety.passContainer,
          icon: Icons.verified_outlined,
          compact: compact,
        ),
      InspectionRating.needsAttention => _TintedBadge(
          label: rating.label,
          color: safety.caution,
          background: safety.cautionContainer,
          icon: Icons.warning_amber_rounded,
          compact: compact,
        ),
      InspectionRating.unsafe => _TintedBadge(
          label: rating.label,
          color: safety.fail,
          background: safety.failContainer,
          icon: Icons.dangerous_outlined,
          compact: compact,
        ),
    };
  }
}

class RepairSeverityBadge extends StatelessWidget {
  const RepairSeverityBadge(this.severity, {super.key, this.compact = false});

  final RepairSeverity severity;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final safety = SafetyColors.of(context);
    return switch (severity) {
      RepairSeverity.low => _TintedBadge(
          label: severity.label,
          color: safety.info,
          background: safety.infoContainer,
          compact: compact,
        ),
      RepairSeverity.medium => _TintedBadge(
          label: severity.label,
          color: safety.caution,
          background: safety.cautionContainer,
          compact: compact,
        ),
      RepairSeverity.high => _TintedBadge(
          label: severity.label,
          color: safety.fail,
          background: safety.failContainer,
          compact: compact,
        ),
      RepairSeverity.critical => _TintedBadge(
          label: severity.label,
          color: safety.fail,
          background: safety.failContainer,
          icon: Icons.priority_high_rounded,
          compact: compact,
        ),
    };
  }
}

class RepairStatusBadge extends StatelessWidget {
  const RepairStatusBadge(this.status, {super.key, this.compact = false});

  final RepairStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final safety = SafetyColors.of(context);
    return switch (status) {
      RepairStatus.open => _TintedBadge(
          label: status.label,
          color: safety.fail,
          background: safety.failContainer,
          compact: compact,
        ),
      RepairStatus.inProgress => _TintedBadge(
          label: status.label,
          color: safety.info,
          background: safety.infoContainer,
          compact: compact,
        ),
      RepairStatus.resolved => _TintedBadge(
          label: status.label,
          color: safety.pass,
          background: safety.passContainer,
          icon: Icons.check_circle_outline,
          compact: compact,
        ),
    };
  }
}
