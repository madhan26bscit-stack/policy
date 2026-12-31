import '../models/policy_acknowledgement_log.dart';

/// A grouped section of policy acknowledgement entries.
class PolicyGroupSection {
  final AcknowledgementStatus status;
  final String title;
  final List<PolicyAcknowledgementLog> entries;

  const PolicyGroupSection({
    required this.status,
    required this.title,
    required this.entries,
  });
}

/// Groups policy entries into Overdue, Due Today, Upcoming, and Acknowledged,
/// sorts each section by earliest due date, and hides empty sections.
List<PolicyGroupSection> groupPolicyEntries(
  List<PolicyAcknowledgementLog> entries,
) {
  const orderedStatuses = [
    (AcknowledgementStatus.overdue, 'Overdue'),
    (AcknowledgementStatus.dueToday, 'Due Today'),
    (AcknowledgementStatus.upcoming, 'Upcoming'),
    (AcknowledgementStatus.acknowledged, 'Acknowledged'),
  ];

  final sections = <PolicyGroupSection>[];
  for (final (status, title) in orderedStatuses) {
    final matching = entries.where((e) => e.status == status).toList()
      ..sort((a, b) => a.timestamp.compareTo(b.timestamp));

    if (matching.isNotEmpty) {
      sections.add(
        PolicyGroupSection(
          status: status,
          title: title,
          entries: matching,
        ),
      );
    }
  }

  return sections;
}
