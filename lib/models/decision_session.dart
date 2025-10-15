class DecisionSession {
  static final DecisionSession instance = DecisionSession._internal();

  // Core data
  String decisionText = '';
  DateTime? timestamp;

  // Thoughts
  List<String> thoughts1 = [];
  List<String> thoughts2 = [];

  // Reflections
  Map<String, String> reflections = {
    'reflection1': '',
    'reflection2': '',
    'reflection3': '',
    'reflection4': '',
    'reflection5': '',
    'reflection6': '',
    'reflection7': '',
    'reflection8': '',
    'reflection9': '',
    'reflection10': '',
    'reflection11': '',
  };

  // Private constructor
  DecisionSession._internal();

  // Reset all fields
  void reset() {
    decisionText = '';
    timestamp = null;
    thoughts1.clear();
    thoughts2.clear();
    reflections.updateAll((key, value) => '');
  }

  // Optional: useful for uploading to Firestore or another backend
  Map<String, dynamic> toJson() {
    return {
      'decisionText': decisionText,
      'timestamp': timestamp?.toIso8601String(),
      'thoughts1': thoughts1,
      'thoughts2': thoughts2,
      ...reflections,
    };
  }
}
