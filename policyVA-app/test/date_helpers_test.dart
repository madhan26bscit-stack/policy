import 'package:flutter_test/flutter_test.dart';
import 'package:policyva_app/utils/date_helpers.dart';

void main() {
  group('date_helpers', () {
    final now = DateTime(2026, 12, 31, 14, 30);

    test('startOfDay strips time to midnight', () {
      expect(startOfDay(now), DateTime(2026, 12, 31, 0, 0, 0));
    });

    test('completed entries are never overdue', () {
      final pastDue = DateTime(2026, 12, 20, 9, 0);
      expect(isOverdue(pastDue, isCompleted: true, now: now), isFalse);
      expect(formatDueLabel(pastDue, isCompleted: true, now: now), 'Completed');
    });

    test('midnight boundary: 23:59 same day is due today, not overdue', () {
      final sameDayLate = DateTime(2026, 12, 31, 23, 59);
      expect(isDueToday(sameDayLate, now: now), isTrue);
      expect(isOverdue(sameDayLate, isCompleted: false, now: now), isFalse);
      expect(daysLeft(sameDayLate, now: now), 0);
      expect(formatDueLabel(sameDayLate, now: now), 'Due today');
    });

    test('yesterday at 23:59 is 1 day overdue', () {
      final yesterdayLate = DateTime(2026, 12, 30, 23, 59);
      expect(isOverdue(yesterdayLate, isCompleted: false, now: now), isTrue);
      expect(daysLeft(yesterdayLate, now: now), -1);
      expect(formatDueLabel(yesterdayLate, now: now), '1 day overdue');
    });

    test('tomorrow formats as Due tomorrow', () {
      final tomorrow = DateTime(2027, 1, 1, 9, 0);
      expect(daysLeft(tomorrow, now: now), 1);
      expect(formatDueLabel(tomorrow, now: now), 'Due tomorrow');
    });
  });
}
