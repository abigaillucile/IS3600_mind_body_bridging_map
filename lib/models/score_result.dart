// lib/models/score_result.dart

/// Simple model to hold the result of scoring a reflection.
///
/// In the AWS version, this will be populated from the response
/// of your API Gateway + Lambda + Bedrock pipeline.
class ScoreResult {
  final double score;          // 0.0–1.0 for now
  final String changeCategory; // e.g., "Meaningful Change"
  final DateTime scoredAt;

  const ScoreResult({
    required this.score,
    required this.changeCategory,
    required this.scoredAt,
  });

  /// Convenience for displaying as a percentage (0–100).
  int get scorePercent => (score * 100).round();
}
