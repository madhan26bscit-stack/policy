import 'date_helpers.dart';

/// Form validators for PolicyVA policy acknowledgement entries.
/// Returns a red inline error message when invalid, or null when valid.
class PolicyValidators {
  PolicyValidators._();

  static String? validatePolicyTitle(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Policy title is required.';
    }
    if (trimmed.length < 3) {
      return 'Policy title must be at least 3 characters.';
    }
    return null;
  }

  static String? validateDepartment(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Department / category is required.';
    }
    return null;
  }

  static String? validateAcknowledgedBy(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Acknowledged-by name is required.';
    }
    return null;
  }

  static String? validateDueDate(
    DateTime? dueDate, {
    bool isNewEntry = true,
    DateTime? now,
  }) {
    if (dueDate == null) {
      return 'Due date is required.';
    }
    if (isNewEntry) {
      final today = startOfDay(now ?? DateTime.now());
      if (startOfDay(dueDate).isBefore(today)) {
        return 'Past due dates are not allowed for new entries.';
      }
    }
    return null;
  }
}
