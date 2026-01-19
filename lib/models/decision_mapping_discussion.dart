// lib/models/decision_mapping_discussion.dart
import 'package:attempt1/models/base_session.dart';

/// Session model for Decision Mapping Discussion (Step 2).
/// Contains: 6 discussion question answers.
class DecisionMappingDiscussion extends BaseSession {
  // Discussion answers (question1 through question6)
  Map<String, String> discussionAnswers = {};

  // Private constructor for singleton pattern
  DecisionMappingDiscussion._internal();
  static final DecisionMappingDiscussion instance = DecisionMappingDiscussion._internal();

  @override
  void reset() {
    timestamp = null;
    discussionAnswers.clear();
    sessionKey = null;
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'timestamp': timestamp?.toIso8601String(),
      'discussionAnswers': discussionAnswers,
      'sessionKey': sessionKey,
    };
  }

  /// Create from JSON (useful for loading from Firebase)
  static DecisionMappingDiscussion fromJson(Map<String, dynamic> json) {
    final discussion = DecisionMappingDiscussion.instance;
    discussion.timestamp = json['timestamp'] != null 
        ? DateTime.parse(json['timestamp']) 
        : null;
    discussion.discussionAnswers = Map<String, String>.from(json['discussionAnswers'] ?? {});
    discussion.sessionKey = json['sessionKey'];
    return discussion;
  }
}
