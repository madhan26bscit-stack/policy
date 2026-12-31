import 'package:flutter/material.dart';
import '../data/sample_policies.dart';
import '../models/policy_topic.dart';
import '../theme/app_theme.dart';
import 'policy_topic_detail_screen.dart';

/// Policy Reference screen with search, category chips, Quick Summary view,
/// and navigation to topic detail view.
class PolicyReferenceScreen extends StatefulWidget {
  const PolicyReferenceScreen({super.key});

  @override
  State<PolicyReferenceScreen> createState() => _PolicyReferenceScreenState();
}

class _PolicyReferenceScreenState extends State<PolicyReferenceScreen> {
  String _searchQuery = '';
  String? _selectedCategory;
  bool _quickSummaryMode = false;

  List<String> get _categories {
    final cats = samplePolicies.map((p) => p.category).toSet().toList();
    cats.sort();
    return cats;
  }

  List<PolicyTopic> get _filteredTopics {
    final query = _searchQuery.trim().toLowerCase();
    return samplePolicies.where((topic) {
      if (_selectedCategory != null && topic.category != _selectedCategory) {
        return false;
      }
      if (query.isEmpty) return true;
      return topic.title.toLowerCase().contains(query) ||
          topic.category.toLowerCase().contains(query) ||
          topic.summary.toLowerCase().contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final topics = _filteredTopics;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Policy Reference'),
        actions: [
          IconButton(
            tooltip: _quickSummaryMode
                ? 'Standard View'
                : 'Quick Summary View',
            onPressed: () =>
                setState(() => _quickSummaryMode = !_quickSummaryMode),
            icon: Icon(
              _quickSummaryMode ? Icons.view_agenda_outlined : Icons.bolt,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: 'Search workplace policies...',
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
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (_) => setState(() => _selectedCategory = null),
                  ),
                ),
                ..._categories.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(cat),
                      selected: _selectedCategory == cat,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = cat),
                    ),
                  );
                }),
              ],
            ),
          ),
          if (_quickSummaryMode)
            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 6, 16, 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.gold.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Quick Summary View — showing key takeaways at a glance.',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.navyDark,
                ),
              ),
            ),
          Expanded(
            child: topics.isEmpty
                ? const Center(
                    child: Text(
                      'No matching policy topics.',
                      style: TextStyle(color: AppColors.slate),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: topics.length,
                    itemBuilder: (context, index) {
                      final topic = topics[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) =>
                                    PolicyTopicDetailScreen(topic: topic),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        topic.title,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.navyDark,
                                        ),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right,
                                      color: AppColors.slate,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  topic.category,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.teal,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _quickSummaryMode &&
                                          topic.keyPoints.isNotEmpty
                                      ? 'Key: ${topic.keyPoints.first}'
                                      : topic.summary,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: AppColors.slateDark,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
