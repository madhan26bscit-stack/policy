import 'package:flutter/material.dart';
import '../models/policy_acknowledgement_log.dart';
import '../theme/app_theme.dart';
import '../utils/date_helpers.dart';
import 'status_badge.dart';

/// Card displaying a single policy acknowledgement log entry.
class PolicyEntryCard extends StatelessWidget {
  final PolicyAcknowledgementLog entry;
  final VoidCallback? onTap;
  final VoidCallback? onToggleAcknowledge;

  const PolicyEntryCard({
    super.key,
    required this.entry,
    this.onTap,
    this.onToggleAcknowledge,
  });

  @override
  Widget build(BuildContext context) {
    final dueLabel = formatDueLabel(
      entry.timestamp,
      isCompleted: entry.isAcknowledged,
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.policyTitle,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.navyDark,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${entry.department} • ${entry.referenceCode}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.slate,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusBadge(status: entry.status),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                entry.summary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.slateDark,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    dueLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.slate,
                    ),
                  ),
                  IconButton(
                    onPressed: onToggleAcknowledge,
                    tooltip: entry.isAcknowledged
                        ? 'Mark as unacknowledged'
                        : 'Acknowledge policy',
                    constraints: const BoxConstraints(
                      minWidth: 44,
                      minHeight: 44,
                    ),
                    icon: Icon(
                      entry.isAcknowledged
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: entry.isAcknowledged
                          ? AppColors.statusGreen
                          : AppColors.teal,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
