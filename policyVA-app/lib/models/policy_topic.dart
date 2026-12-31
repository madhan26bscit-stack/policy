/// Represents a workplace policy reference topic in PolicyVA.
class PolicyTopic {
  final String id;
  final String title;
  final String category;
  final String summary;
  final String plainExplanation;
  final List<String> examples;
  final List<String> keyPoints;
  final List<String> policyReferences;

  const PolicyTopic({
    required this.id,
    required this.title,
    required this.category,
    required this.summary,
    required this.plainExplanation,
    required this.examples,
    required this.keyPoints,
    required this.policyReferences,
  });
}
