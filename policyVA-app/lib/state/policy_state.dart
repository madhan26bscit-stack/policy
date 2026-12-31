import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/sample_acknowledgement_logs.dart';
import '../models/policy_acknowledgement_log.dart';
import '../utils/date_helpers.dart';

/// Application state managing policy acknowledgement entries, search,
/// status filters, CRUD operations, and summary counts.
class PolicyState extends ChangeNotifier {
  static const String storageKey = 'policyva_entries_v1';

  final List<PolicyAcknowledgementLog> _entries;
  final SharedPreferences? _prefs;
  String _searchQuery = '';
  AcknowledgementStatus? _activeFilter;

  PolicyState({
    List<PolicyAcknowledgementLog>? initialEntries,
    SharedPreferences? prefs,
  })  : _entries = List.of(initialEntries ?? getSampleAcknowledgementLogs()),
        _prefs = prefs;

  /// Loads persisted policy entries from SharedPreferences.
  /// Falls back to sample entries if data is missing or corrupt.
  Future<void> loadFromStorage() async {
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    final raw = prefs.getString(storageKey);
    if (raw == null || raw.isEmpty) {
      await _saveToStorage(prefs);
      return;
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        throw const FormatException('Expected a JSON list');
      }
      final loaded = decoded
          .map((item) =>
              PolicyAcknowledgementLog.fromJson(item as Map<String, dynamic>))
          .toList();
      _entries
        ..clear()
        ..addAll(loaded);
      notifyListeners();
    } catch (_) {
      // Corrupt data: reset to sample entries and persist clean state.
      _entries
        ..clear()
        ..addAll(getSampleAcknowledgementLogs());
      await _saveToStorage(prefs);
      notifyListeners();
    }
  }

  Future<void> _saveToStorage([SharedPreferences? prefsOverride]) async {
    try {
      final prefs = prefsOverride ?? _prefs ?? await SharedPreferences.getInstance();
      final encoded = jsonEncode(_entries.map((e) => e.toJson()).toList());
      await prefs.setString(storageKey, encoded);
    } catch (_) {
      // Ignore storage write errors in non-initialized test environments.
    }
  }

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
    _saveToStorage();
    notifyListeners();
  }

  void updateEntry(PolicyAcknowledgementLog updated) {
    final index = _entries.indexWhere((e) => e.id == updated.id);
    if (index == -1) return;
    _entries[index] = updated;
    _saveToStorage();
    notifyListeners();
  }

  void deleteEntry(String id) {
    _entries.removeWhere((e) => e.id == id);
    _saveToStorage();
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
    _saveToStorage();
    notifyListeners();
  }
}
