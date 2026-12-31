import '../models/policy_acknowledgement_log.dart';

/// Returns 6 sample policy acknowledgement log entries relative to today:
/// 2 overdue, 1 due today, 2 upcoming, and 1 acknowledged.
List<PolicyAcknowledgementLog> getSampleAcknowledgementLogs([DateTime? now]) {
  final reference = now ?? DateTime.now();
  final today = DateTime(reference.year, reference.month, reference.day, 9, 0);

  return [
    // 2 Overdue
    PolicyAcknowledgementLog(
      id: 'ack-1',
      policyTitle: 'Code of Conduct',
      department: 'Legal & Compliance',
      referenceCode: 'CORP-ETH-001',
      summary: 'Annual ethics, conflict of interest, and integrity attestation.',
      status: AcknowledgementStatus.overdue,
      isAcknowledged: false,
      timestamp: today.subtract(const Duration(days: 5)),
      notes: 'Overdue by 5 days. Please review §1.1 and submit your attestation.',
    ),
    PolicyAcknowledgementLog(
      id: 'ack-2',
      policyTitle: 'Data Privacy',
      department: 'Privacy & InfoSec',
      referenceCode: 'PRIV-001',
      summary: 'Updated global data protection and breach reporting standards.',
      status: AcknowledgementStatus.overdue,
      isAcknowledged: false,
      timestamp: today.subtract(const Duration(days: 2)),
      notes: 'Overdue by 2 days. Required for all staff handling customer records.',
    ),

    // 1 Due Today
    PolicyAcknowledgementLog(
      id: 'ack-3',
      policyTitle: 'Anti-Harassment / POSH',
      department: 'Human Resources',
      referenceCode: 'HR-POSH-001',
      summary: 'Mandatory workplace respect and POSH awareness acknowledgement.',
      status: AcknowledgementStatus.dueToday,
      isAcknowledged: false,
      timestamp: today,
      notes: 'Due today by 6:00 PM. Includes Internal Committee contact directory.',
    ),

    // 2 Upcoming
    PolicyAcknowledgementLog(
      id: 'ack-4',
      policyTitle: 'IT / Acceptable Use',
      department: 'Information Technology',
      referenceCode: 'IT-AUP-001',
      summary: 'Device security, MFA, and approved AI/cloud tool usage.',
      status: AcknowledgementStatus.upcoming,
      isAcknowledged: false,
      timestamp: today.add(const Duration(days: 4)),
      notes: 'Due in 4 days. Review updated AI tool usage guidelines.',
    ),
    PolicyAcknowledgementLog(
      id: 'ack-5',
      policyTitle: 'Health and Safety',
      department: 'Facilities & EHS',
      referenceCode: 'OPS-EHS-001',
      summary: 'Workplace ergonomics, hazard reporting, and evacuation procedures.',
      status: AcknowledgementStatus.upcoming,
      isAcknowledged: false,
      timestamp: today.add(const Duration(days: 10)),
      notes: 'Due in 10 days ahead of Q1 fire safety drill.',
    ),

    // 1 Acknowledged
    PolicyAcknowledgementLog(
      id: 'ack-6',
      policyTitle: 'Attendance and Leave',
      department: 'Human Resources',
      referenceCode: 'HR-ATT-001',
      summary: 'Working hours, hybrid schedule, and annual leave policy.',
      status: AcknowledgementStatus.acknowledged,
      isAcknowledged: true,
      timestamp: today.subtract(const Duration(days: 7)),
      notes: 'Acknowledged on time. Receipt stored in HR portal.',
    ),
  ];
}
