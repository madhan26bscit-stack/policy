import 'package:flutter/material.dart';
import '../models/policy_topic.dart';
import '../theme/app_theme.dart';

/// Detail view for a workplace policy reference topic showing
/// plain explanation, examples, key points, and policy references.
class PolicyTopicDetailScreen extends StatelessWidget {
  final PolicyTopic topic;

  const PolicyTopicDetailScreen({
    super.key,
    required this.topic,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(topic.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.teal.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                topic.category,
                style: const TextStyle(
                  color: AppColors.teal,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              topic.summary,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.navyDark,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 20),
            _SectionBlock(
              title: 'Plain Explanation',
              icon: Icons.lightbulb_outline,
              child: Text(
                topic.plainExplanation,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.slateDark,
                  height: 1.5,
                ),
              ),
            ),
            _SectionBlock(
              title: 'Examples',
              icon: Icons.check_circle_outline,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: topic.examples
                    .map((ex) => _BulletItem(text: ex))
                    .toList(),
              ),
            ),
            _SectionBlock(
              title: 'Key Points',
              icon: Icons.star_outline,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: topic.keyPoints
                    .map((kp) => _BulletItem(text: kp))
                    .toList(),
              ),
            ),
            _SectionBlock(
              title: 'Policy References',
              icon: Icons.gavel_outlined,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: topic.policyReferences
                    .map((ref) => _BulletItem(text: ref))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionBlock extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionBlock({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: AppColors.teal),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navyDark,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

class _BulletItem extends StatelessWidget {
  final String text;

  const _BulletItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '• ',
            style: TextStyle(
              color: AppColors.teal,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.slateDark,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
