import 'package:flutter_test/flutter_test.dart';
import 'package:policyva_app/models/policy_acknowledgement_log.dart';
import 'package:policyva_app/utils/policy_grouping.dart';

void main() {
  group('groupPolicyEntries', () {
    test('groups into Overdue, Due Today, Upcoming, Acknowledged and hides empty sections', () {
      final entries = [
        PolicyAcknowledgementLog(
          id: '1',
          policyTitle: 'Upcoming Later',
          department: 'IT',
          referenceCode: 'IT-2',
          summary: 'Later',
          status: AcknowledgementStatus.upcoming,
          isAcknowledged: false,
          timestamp: DateTime(2027, 1, 10),
          notes: '',
        ),
        PolicyAcknowledgementLog(
          id: '2',
          policyTitle: 'Upcoming Earlier',
          department: 'IT',
          referenceCode: 'IT-1',
          summary: 'Earlier',
          status: AcknowledgementStatus.upcoming,
          isAcknowledged: false,
          timestamp: DateTime(2027, 1, 3),
          notes: '',
        ),
        PolicyAcknowledgementLog(
          id: '3',
          policyTitle: 'Overdue Policy',
          department: 'Legal',
          referenceCode: 'LEG-1',
          summary: 'Overdue',
          status: AcknowledgementStatus.overdue,
          isAcknowledged: false,
          timestamp: DateTime(2026, 12, 25),
          notes: '',
        ),
      ];

      final sections = groupPolicyEntries(entries);

      // Empty sections (Due Today, Acknowledged) are hidden.
      expect(sections.length, 2);
      expect(sections[0].title, 'Overdue');
      expect(sections[1].title, 'Upcoming');
      // Sorted by earliest due date.
      expect(sections[1].entries.first.id, '2');
      expect(sections[1].entries.last.id, '1');
    });
  });
}
