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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'policyTitle': policyTitle,
      'department': department,
      'referenceCode': referenceCode,
      'summary': summary,
      'status': status.name,
      'isAcknowledged': isAcknowledged,
      'timestamp': timestamp.toIso8601String(),
      'notes': notes,
    };
  }

  factory PolicyAcknowledgementLog.fromJson(Map<String, dynamic> json) {
    final statusName = json['status'] as String? ?? 'upcoming';
    final status = AcknowledgementStatus.values.firstWhere(
      (s) => s.name == statusName,
      orElse: () => AcknowledgementStatus.upcoming,
    );

    return PolicyAcknowledgementLog(
      id: json['id'] as String,
      policyTitle: json['policyTitle'] as String,
      department: json['department'] as String,
      referenceCode: json['referenceCode'] as String,
      summary: json['summary'] as String,
      status: status,
      isAcknowledged: json['isAcknowledged'] as bool? ?? false,
      timestamp: DateTime.parse(json['timestamp'] as String).toLocal(),
      notes: json['notes'] as String? ?? '',
    );
  }
}
