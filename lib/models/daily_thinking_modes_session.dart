// lib/models/daily_thinking_modes_session.dart
import 'package:attempt1/models/base_session.dart';

/// Session model for Daily Thinking Modes and Activities (Step 2).
/// Contains: decision text, thoughts from 2 maps, and 7 reflection answers.
/// Note: reflection1-3 are special (sliders + free response), reflection4-7 are standard.
class DailyThinkingModesSession extends BaseSession {
  // Core data
  String decisionText = '';
  
  // Thoughts from Map 1 and Map 2
  List<String> thoughts1 = [];
  List<String> thoughts2 = [];
  
  // Reflections (7 total)
  // reflection1: slider value (mind cluttered/clear) - stored as String or double
  // reflection2: slider value (body tense/relaxed) - stored as String or double
  // reflection3: free response (where/how body is tense) - stored as String
  // reflection4-7: standard text responses from Map 2
  Map<String, dynamic> reflections = {}; // Using dynamic to support slider values

  // Private constructor for singleton pattern
  DailyThinkingModesSession._internal();
  static final DailyThinkingModesSession instance = DailyThinkingModesSession._internal();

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
      'reflections': reflections, // Can contain String or numeric values
      'sessionKey': sessionKey,
    };
  }

  /// Create from JSON (useful for loading from Firebase)
  static DailyThinkingModesSession fromJson(Map<String, dynamic> json) {
    final session = DailyThinkingModesSession.instance;
    session.decisionText = json['decisionText'] ?? '';
    session.timestamp = json['timestamp'] != null 
        ? DateTime.parse(json['timestamp']) 
        : null;
    session.thoughts1 = List<String>.from(json['thoughts1'] ?? []);
    session.thoughts2 = List<String>.from(json['thoughts2'] ?? []);
    session.reflections = Map<String, dynamic>.from(json['reflections'] ?? {});
    session.sessionKey = json['sessionKey'];
    return session;
  }
}
