import 'package:flutter/material.dart';
import '../models/policy_acknowledgement_log.dart';
import '../state/policy_state.dart';
import '../theme/app_theme.dart';
import '../widgets/policy_entry_card.dart';
import 'add_edit_entry_screen.dart';

/// Main Policy Log Board screen showing today's date, acknowledgement summary,
/// search bar, status filter chips, entry cards list, and a floating + button.
class PolicyLogBoardScreen extends StatelessWidget {
  final PolicyState policyState;
  final VoidCallback? onAddEntry;
  final ValueChanged<PolicyAcknowledgementLog>? onEntryTap;

  const PolicyLogBoardScreen({
    super.key,
    required this.policyState,
    this.onAddEntry,
    this.onEntryTap,
  });

  void _toggleFilter(AcknowledgementStatus status) {
    if (policyState.activeFilter == status) {
      policyState.setFilter(null);
    } else {
      policyState.setFilter(status);
    }
  }

  String _formatToday(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  Future<void> _confirmDelete(
    BuildContext context,
    PolicyAcknowledgementLog entry,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Policy Entry'),
        content: Text(
          'Are you sure you want to delete "${entry.policyTitle}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.statusRed),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      policyState.deleteEntry(entry.id);
    }
  }

  void _openAddEdit(
    BuildContext context, {
    PolicyAcknowledgementLog? existingEntry,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AddEditEntryScreen(
          existingEntry: existingEntry,
          onSave: (entry) {
            if (existingEntry != null) {
              policyState.updateEntry(entry);
            } else {
              policyState.addEntry(entry);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: policyState,
      builder: (context, _) {
        final entries = policyState.filteredEntries;
        final totalCount = policyState.entries.length;
        final ackCount = policyState.acknowledgedCount;
        final todayText = _formatToday(DateTime.now());

        return Scaffold(
          appBar: AppBar(
            title: const Text('Policy Log'),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: onAddEntry ?? () => _openAddEdit(context),
            backgroundColor: AppColors.teal,
            foregroundColor: Colors.white,
            child: const Icon(Icons.add),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                color: AppColors.navy,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      todayText,
                      style: const TextStyle(
                        color: AppColors.slateLight,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$ackCount of $totalCount acknowledged',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  onChanged: policyState.setSearchQuery,
                  decoration: InputDecoration(
                    hintText: 'Search policies, departments, or codes...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.cardBorder),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.cardBorder),
                    ),
                  ),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Row(
                  children: [
                    _FilterChipItem(
                      label: 'All ($totalCount)',
                      selected: policyState.activeFilter == null,
                      onSelected: () => policyState.setFilter(null),
                    ),
                    _FilterChipItem(
                      label: 'Overdue (${policyState.overdueCount})',
                      selected: policyState.activeFilter ==
                          AcknowledgementStatus.overdue,
                      onSelected: () =>
                          _toggleFilter(AcknowledgementStatus.overdue),
                    ),
                    _FilterChipItem(
                      label: 'Today (${policyState.todayCount})',
                      selected: policyState.activeFilter ==
                          AcknowledgementStatus.dueToday,
                      onSelected: () =>
                          _toggleFilter(AcknowledgementStatus.dueToday),
                    ),
                    _FilterChipItem(
                      label: 'Upcoming (${policyState.upcomingCount})',
                      selected: policyState.activeFilter ==
                          AcknowledgementStatus.upcoming,
                      onSelected: () =>
                          _toggleFilter(AcknowledgementStatus.upcoming),
                    ),
                    _FilterChipItem(
                      label: 'Acknowledged ($ackCount)',
                      selected: policyState.activeFilter ==
                          AcknowledgementStatus.acknowledged,
                      onSelected: () =>
                          _toggleFilter(AcknowledgementStatus.acknowledged),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    await policyState.loadFromStorage();
                  },
                  child: entries.isEmpty
                      ? ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(32),
                          children: [
                            const SizedBox(height: 48),
                            const Icon(
                              Icons.inbox_outlined,
                              size: 56,
                              color: AppColors.slateLight,
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'No matching policy entries.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.navyDark,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Try clearing your filters or add a new policy entry.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.slate,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Center(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  policyState.setSearchQuery('');
                                  policyState.setFilter(null);
                                },
                                icon: const Icon(Icons.refresh),
                                label: const Text('Reset Filters'),
                              ),
                            ),
                          ],
                        )
                      : ListView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                          itemCount: entries.length,
                          itemBuilder: (context, index) {
                            final entry = entries[index];
                            return AnimatedSwitcher(
                              duration: const Duration(milliseconds: 220),
                              child: PolicyEntryCard(
                                key: ValueKey('${entry.id}-${entry.isAcknowledged}'),
                                entry: entry,
                                onTap: onEntryTap != null
                                    ? () => onEntryTap!(entry)
                                    : () => _openAddEdit(
                                          context,
                                          existingEntry: entry,
                                        ),
                                onToggleAcknowledge: () =>
                                    policyState.toggleAcknowledgement(entry.id),
                                onDelete: () => _confirmDelete(context, entry),
                              ),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _FilterChipItem({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  Future<void> _confirmDelete(
    BuildContext context,
    PolicyAcknowledgementLog entry,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Policy Entry'),
        content: Text(
          'Are you sure you want to delete "${entry.policyTitle}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.statusRed),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      policyState.deleteEntry(entry.id);
    }
  }

  void _openAddEdit(
    BuildContext context, {
    PolicyAcknowledgementLog? existingEntry,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AddEditEntryScreen(
          existingEntry: existingEntry,
          onSave: (entry) {
            if (existingEntry != null) {
              policyState.updateEntry(entry);
            } else {
              policyState.addEntry(entry);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onSelected(),
      ),
    );
  }
}
