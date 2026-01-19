// lib/models/troubling_situation_discussion.dart
import 'package:attempt1/models/base_session.dart';

/// Session model for Troubling Situation Discussion (Step 2).
/// Contains: 5 discussion question answers.
class TroublingSituationDiscussion extends BaseSession {
  // Discussion answers (question1 through question5)
  Map<String, String> discussionAnswers = {};

  // Private constructor for singleton pattern
  TroublingSituationDiscussion._internal();
  static final TroublingSituationDiscussion instance = TroublingSituationDiscussion._internal();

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
  static TroublingSituationDiscussion fromJson(Map<String, dynamic> json) {
    final discussion = TroublingSituationDiscussion.instance;
    discussion.timestamp = json['timestamp'] != null 
        ? DateTime.parse(json['timestamp']) 
        : null;
    discussion.discussionAnswers = Map<String, String>.from(json['discussionAnswers'] ?? {});
    discussion.sessionKey = json['sessionKey'];
    return discussion;
  }
}
