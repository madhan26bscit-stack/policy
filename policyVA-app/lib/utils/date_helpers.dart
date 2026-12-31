/// Pure date helper functions for policy acknowledgement due dates.
/// All date comparisons normalize to the start of the calendar day.

DateTime startOfDay(DateTime date) {
  return DateTime(date.year, date.month, date.day);
}

bool isOverdue(
  DateTime dueDate, {
  bool isCompleted = false,
  DateTime? now,
}) {
  if (isCompleted) return false;
  final today = startOfDay(now ?? DateTime.now());
  return startOfDay(dueDate).isBefore(today);
}

bool isDueToday(
  DateTime dueDate, {
  DateTime? now,
}) {
  final today = startOfDay(now ?? DateTime.now());
  return startOfDay(dueDate) == today;
}

int daysLeft(
  DateTime dueDate, {
  DateTime? now,
}) {
  final today = startOfDay(now ?? DateTime.now());
  return startOfDay(dueDate).difference(today).inDays;
}

String formatDueLabel(
  DateTime dueDate, {
  bool isCompleted = false,
  DateTime? now,
}) {
  if (isCompleted) return 'Completed';

  final diff = daysLeft(dueDate, now: now);
  if (diff < 0) {
    final overdueDays = diff.abs();
    return overdueDays == 1 ? '1 day overdue' : '$overdueDays days overdue';
  }
  if (diff == 0) return 'Due today';
  if (diff == 1) return 'Due tomorrow';
  return 'Due in $diff days';
}

/// Formats a date like "Mon, 14 Dec".
String formatShortDueDate(DateTime date) {
  const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final weekday = weekdays[date.weekday - 1];
  final month = months[date.month - 1];
  return '$weekday, ${date.day} $month';
}
