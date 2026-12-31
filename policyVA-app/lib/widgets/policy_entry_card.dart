import 'package:flutter/material.dart';
import '../models/policy_acknowledgement_log.dart';
import '../theme/app_theme.dart';
import '../utils/date_helpers.dart';
import 'status_badge.dart';

/// Card displaying a single policy acknowledgement log entry with
/// title, category badge, reference code, acknowledged-by info, due label,
/// notes preview, status color helper, 44x44 toggle circle, tap-to-edit,
/// and delete icon.
class PolicyEntryCard extends StatelessWidget {
  final PolicyAcknowledgementLog entry;
  final VoidCallback? onTap;
  final VoidCallback? onToggleAcknowledge;
  final VoidCallback? onDelete;

  const PolicyEntryCard({
    super.key,
    required this.entry,
    this.onTap,
    this.onToggleAcknowledge,
    this.onDelete,
  });

  static Color statusColor(AcknowledgementStatus status) {
    return switch (status) {
      AcknowledgementStatus.overdue => AppColors.statusRed,
      AcknowledgementStatus.dueToday => AppColors.statusOrange,
      AcknowledgementStatus.upcoming => AppColors.slate,
      AcknowledgementStatus.acknowledged => AppColors.statusGreen,
    };
  }

  @override
  Widget build(BuildContext context) {
    final dueLabel = formatDueLabel(
      entry.timestamp,
      isCompleted: entry.isAcknowledged,
    );
    final overdue = isOverdue(
      entry.timestamp,
      isCompleted: entry.isAcknowledged,
    );
    final dueToday = !entry.isAcknowledged && isDueToday(entry.timestamp);
    final effectiveStatus = entry.isAcknowledged
        ? AcknowledgementStatus.acknowledged
        : overdue
            ? AcknowledgementStatus.overdue
            : dueToday
                ? AcknowledgementStatus.dueToday
                : AcknowledgementStatus.upcoming;
    final accentColor = statusColor(effectiveStatus);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(color: accentColor, width: 4),
          ),
        ),
        child: Opacity(
          opacity: entry.isAcknowledged ? 0.72 : 1.0,
          child: InkWell(
        onTap: onTap,
        onLongPress: onDelete,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 44x44 toggle circle
              SizedBox(
                width: 44,
                height: 44,
                child: IconButton(
                  onPressed: onToggleAcknowledge,
                  tooltip: entry.isAcknowledged
                      ? 'Mark as unacknowledged'
                      : 'Acknowledge policy',
                  icon: Icon(
                    entry.isAcknowledged
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: entry.isAcknowledged
                        ? AppColors.statusGreen
                        : accentColor,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            entry.policyTitle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: entry.isAcknowledged
                                  ? AppColors.slateLight
                                  : AppColors.navyDark,
                              decoration: entry.isAcknowledged
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusBadge(status: effectiveStatus),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.navy.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            entry.department,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.navy,
                            ),
                          ),
                        ),
                        Text(
                          entry.referenceCode,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.slate,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      entry.isAcknowledged
                          ? 'AcknowledgedAt ${formatShortDueDate(entry.timestamp)} ${entry.timestamp.hour.toString().padLeft(2, '0')}:${entry.timestamp.minute.toString().padLeft(2, '0')}'
                          : 'Pending acknowledgement • $dueLabel',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: accentColor,
                      ),
                    ),
                    if (entry.notes.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        entry.notes,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.slateDark,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (onDelete != null)
                SizedBox(
                  width: 44,
                  height: 44,
                  child: IconButton(
                    onPressed: onDelete,
                    tooltip: 'Delete entry',
                    icon: const Icon(
                      Icons.delete_outline,
                      color: AppColors.statusRed,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
        ),
      ),
    );
  }
}
