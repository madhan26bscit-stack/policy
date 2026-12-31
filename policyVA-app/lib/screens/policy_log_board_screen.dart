import 'package:flutter/material.dart';
import '../models/policy_acknowledgement_log.dart';
import '../state/policy_state.dart';
import '../theme/app_theme.dart';
import '../widgets/policy_entry_card.dart';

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

  String _formatToday(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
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
            onPressed: onAddEntry ?? () {},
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
                          policyState.setFilter(AcknowledgementStatus.overdue),
                    ),
                    _FilterChipItem(
                      label: 'Today (${policyState.todayCount})',
                      selected: policyState.activeFilter ==
                          AcknowledgementStatus.dueToday,
                      onSelected: () =>
                          policyState.setFilter(AcknowledgementStatus.dueToday),
                    ),
                    _FilterChipItem(
                      label: 'Upcoming (${policyState.upcomingCount})',
                      selected: policyState.activeFilter ==
                          AcknowledgementStatus.upcoming,
                      onSelected: () =>
                          policyState.setFilter(AcknowledgementStatus.upcoming),
                    ),
                    _FilterChipItem(
                      label: 'Acknowledged ($ackCount)',
                      selected: policyState.activeFilter ==
                          AcknowledgementStatus.acknowledged,
                      onSelected: () => policyState
                          .setFilter(AcknowledgementStatus.acknowledged),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: entries.isEmpty
                    ? const Center(
                        child: Text(
                          'No matching policy entries.',
                          style: TextStyle(color: AppColors.slate),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                        itemCount: entries.length,
                        itemBuilder: (context, index) {
                          final entry = entries[index];
                          return PolicyEntryCard(
                            entry: entry,
                            onTap: onEntryTap != null
                                ? () => onEntryTap!(entry)
                                : null,
                            onToggleAcknowledge: () =>
                                policyState.toggleAcknowledgement(entry.id),
                          );
                        },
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
