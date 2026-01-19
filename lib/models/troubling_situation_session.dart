// lib/models/troubling_situation_session.dart
import 'package:attempt1/models/base_session.dart';

/// Session model for Troubling Situation Map Flow (Step 2).
/// Contains: decision text, thoughts from 2 maps, and 6 reflection answers.
class TroublingSituationSession extends BaseSession {
  // Core data
  String decisionText = '';
  
  // Thoughts from Map 1 and Map 2
  List<String> thoughts1 = [];
  List<String> thoughts2 = [];
  
  // Reflections (6 total: reflection1-3 from Map 1, reflection4-6 from Map 2)
  Map<String, String> reflections = {};

  // Private constructor for singleton pattern
  TroublingSituationSession._internal();
  static final TroublingSituationSession instance = TroublingSituationSession._internal();

  @override
  void reset() {
    decisionText = '';
    timestamp = null;
    thoughts1.clear();
    thoughts2.clear();
    reflections.clear();
    sessionKey = null;
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'decisionText': decisionText,
      'timestamp': timestamp?.toIso8601String(),
      'thoughts1': thoughts1,
      'thoughts2': thoughts2,
      'reflections': reflections,
      'sessionKey': sessionKey,
    };
  }

  /// Create from JSON (useful for loading from Firebase)
  static TroublingSituationSession fromJson(Map<String, dynamic> json) {
    final session = TroublingSituationSession.instance;
    session.decisionText = json['decisionText'] ?? '';
    session.timestamp = json['timestamp'] != null 
        ? DateTime.parse(json['timestamp']) 
        : null;
    session.thoughts1 = List<String>.from(json['thoughts1'] ?? []);
    session.thoughts2 = List<String>.from(json['thoughts2'] ?? []);
    session.reflections = Map<String, String>.from(json['reflections'] ?? {});
    session.sessionKey = json['sessionKey'];
    return session;
  }
}
