/// Status of a policy acknowledgement log entry.
enum AcknowledgementStatus {
  overdue,
  dueToday,
  upcoming,
  acknowledged,
}

/// Represents a policy acknowledgement log entry in PolicyVA.
class PolicyAcknowledgementLog {
  final String id;
  final String policyTitle;
  final String department;
  final String referenceCode;
  final String summary;
  final AcknowledgementStatus status;
  final bool isAcknowledged;
  final DateTime timestamp;
  final String notes;

  const PolicyAcknowledgementLog({
    required this.id,
    required this.policyTitle,
    required this.department,
    required this.referenceCode,
    required this.summary,
    required this.status,
    required this.isAcknowledged,
    required this.timestamp,
    required this.notes,
  });
}
