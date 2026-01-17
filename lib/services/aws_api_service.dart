// lib/services/aws_api_service.dart

import 'package:flutter/foundation.dart';
import 'package:attempt1/config/app_config.dart';
import 'package:attempt1/models/score_result.dart';

/// Simple singleton API client for AWS.
///
/// Right now it's just a placeholder. We'll add real HTTP calls
/// (for scoring and saving sessions) in later steps.
class AwsApiService {
  AwsApiService._();
  static final AwsApiService instance = AwsApiService._();

  /// Base URL for your future AWS API Gateway.
  String get baseUrl => AppConfig.apiBaseUrl;

  /// Stub method that "scores" a reflection.
  ///
  /// For now this does NOT call AWS. It just:
  /// - Logs what it would do
  /// - Computes a fake score based on the difference in text lengths
  /// - Derives a changeCategory from that score
  ///
  /// Later, we will replace this logic with a real HTTP POST to
  ///   $baseUrl/score
  /// backed by Lambda + Bedrock.
  Future<ScoreResult> scoreReflection({
    required String preText,
    required String postText,
  }) async {
    debugPrint('AwsApiService.scoreReflection → would POST to '
        '$baseUrl/score with preText/postText');

    // ⚠️ Temporary fake logic: use length difference as a stand-in
    final diff = (preText.length - postText.length).abs();

    // Make a fake similarity-ish score between 0.0 and 1.0
    double score = 1.0 / (1.0 + diff / 100.0);
    if (score < 0.0) score = 0.0;
    if (score > 1.0) score = 1.0;

    // Map score to a change category
    String category;
    if (score >= 0.8) {
      category = 'No or Minimal Change';
    } else if (score >= 0.5) {
      category = 'Minor Change';
    } else {
      category = 'Meaningful Change';
    }

    return ScoreResult(
      score: score,
      changeCategory: category,
      scoredAt: DateTime.now(),
    );
  }
}
