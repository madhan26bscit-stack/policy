import 'package:flutter/material.dart';
import '../models/policy_acknowledgement_log.dart';
import '../theme/app_theme.dart';

/// Reusable status badge for Overdue (red), Due Today (orange),
/// Upcoming (blue/grey), and Acknowledged (green).
class StatusBadge extends StatelessWidget {
  final AcknowledgementStatus status;

  const StatusBadge({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      AcknowledgementStatus.overdue => ('Overdue', AppColors.statusRed),
      AcknowledgementStatus.dueToday => ('Due Today', AppColors.statusOrange),
      AcknowledgementStatus.upcoming => ('Upcoming', AppColors.slate),
      AcknowledgementStatus.acknowledged =>
        ('Acknowledged', AppColors.statusGreen),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
