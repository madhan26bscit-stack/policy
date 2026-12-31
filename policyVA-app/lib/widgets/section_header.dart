import 'package:flutter/material.dart';
import '../models/policy_acknowledgement_log.dart';
import '../theme/app_theme.dart';
import 'policy_entry_card.dart';

/// Section header displaying a colored status dot, title, and entry count.
class SectionHeader extends StatelessWidget {
  final AcknowledgementStatus status;
  final String title;
  final int count;

  const SectionHeader({
    super.key,
    required this.status,
    required this.title,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final dotColor = PolicyEntryCard.statusColor(status);

    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.navyDark,
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: dotColor.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: dotColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
