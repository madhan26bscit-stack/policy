import 'package:flutter/foundation.dart';
import '../data/sample_acknowledgement_logs.dart';
import '../models/policy_acknowledgement_log.dart';
import '../utils/date_helpers.dart';

/// Application state managing policy acknowledgement entries, search,
/// status filters, CRUD operations, and summary counts.
class PolicyState extends ChangeNotifier {
  final List<PolicyAcknowledgementLog> _entries;
  String _searchQuery = '';
  AcknowledgementStatus? _activeFilter;

  PolicyState({List<PolicyAcknowledgementLog>? initialEntries})
      : _entries = List.of(initialEntries ?? getSampleAcknowledgementLogs());

  List<PolicyAcknowledgementLog> get entries => List.unmodifiable(_entries);
  String get searchQuery => _searchQuery;
  AcknowledgementStatus? get activeFilter => _activeFilter;

  int get overdueCount =>
      _entries.where((e) => e.status == AcknowledgementStatus.overdue).length;

  int get todayCount =>
      _entries.where((e) => e.status == AcknowledgementStatus.dueToday).length;

  int get upcomingCount =>
      _entries.where((e) => e.status == AcknowledgementStatus.upcoming).length;

  int get acknowledgedCount =>
      _entries.where((e) => e.status == AcknowledgementStatus.acknowledged).length;

  List<PolicyAcknowledgementLog> get filteredEntries {
    final query = _searchQuery.trim().toLowerCase();
    return _entries.where((entry) {
      if (_activeFilter != null && entry.status != _activeFilter) {
        return false;
      }
      if (query.isEmpty) return true;
      return entry.policyTitle.toLowerCase().contains(query) ||
          entry.department.toLowerCase().contains(query) ||
          entry.referenceCode.toLowerCase().contains(query) ||
          entry.summary.toLowerCase().contains(query);
    }).toList();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setFilter(AcknowledgementStatus? filter) {
    if (_activeFilter == filter) return;
    _activeFilter = filter;
    notifyListeners();
  }

  void addEntry(PolicyAcknowledgementLog entry) {
    _entries.insert(0, entry);
    notifyListeners();
  }

  void updateEntry(PolicyAcknowledgementLog updated) {
    final index = _entries.indexWhere((e) => e.id == updated.id);
    if (index == -1) return;
    _entries[index] = updated;
    notifyListeners();
  }

  void deleteEntry(String id) {
    _entries.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void toggleAcknowledgement(String id) {
    final index = _entries.indexWhere((e) => e.id == id);
    if (index == -1) return;

    final current = _entries[index];
    final nextAcknowledged = !current.isAcknowledged;
    final now = DateTime.now();

    final AcknowledgementStatus nextStatus;
    if (nextAcknowledged) {
      nextStatus = AcknowledgementStatus.acknowledged;
    } else if (isOverdue(current.timestamp, now: now)) {
      nextStatus = AcknowledgementStatus.overdue;
    } else if (isDueToday(current.timestamp, now: now)) {
      nextStatus = AcknowledgementStatus.dueToday;
    } else {
      nextStatus = AcknowledgementStatus.upcoming;
    }

    _entries[index] = PolicyAcknowledgementLog(
      id: current.id,
      policyTitle: current.policyTitle,
      department: current.department,
      referenceCode: current.referenceCode,
      summary: current.summary,
      status: nextStatus,
      isAcknowledged: nextAcknowledged,
      timestamp: nextAcknowledged ? now : current.timestamp,
      notes: current.notes,
    );
    notifyListeners();
  }
}
