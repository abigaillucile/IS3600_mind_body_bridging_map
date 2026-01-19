import 'package:shared_preferences/shared_preferences.dart';

/// Tracks local progress for the 5-day x 3-mapping flow using SharedPreferences.
/// - Unlock/complete per (day, mapping)
/// - Tracks step completion (Introduction, Step 1, Step 2 sub-sections, etc.)
/// - Persist a last-session key (e.g., "day2_map3") for resume
/// - Default: Introduction is unlocked
class ProgressService {
  ProgressService._();
  static final ProgressService instance = ProgressService._();

  SharedPreferences? _prefs;

  /// Call once at startup (e.g., in main.dart) before using this service.
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // -------------------------
  // Key helpers
  // -------------------------
  String _kUnlocked(int day, int mapping) => 'day${day}_map${mapping}_unlocked';
  String _kCompleted(int day, int mapping) => 'day${day}_map${mapping}_completed';

  static const String _kLastSessionKey = 'last_session_key';
  static const String _kCurrentDay = 'current_day';
  static const String _kCurrentMapping = 'current_mapping';

  // Step tracking keys
  String _kStepUnlocked(String stepKey) => 'step_${stepKey}_unlocked';
  String _kStepCompleted(String stepKey) => 'step_${stepKey}_completed';

  // -------------------------
  // Guards
  // -------------------------
  void _ensureInit() {
    if (_prefs == null) {
      throw StateError(
        'ProgressService not initialized. Call await ProgressService.instance.init() in main() before use.',
      );
    }
  }

  // -------------------------
  // Queries
  // -------------------------
  bool isUnlocked(int day, int mapping) {
    _ensureInit();
    if (day == 1 && mapping == 1) return true; // default unlocked start
    return _prefs!.getBool(_kUnlocked(day, mapping)) ?? false;
  }

  bool isCompleted(int day, int mapping) {
    _ensureInit();
    return _prefs!.getBool(_kCompleted(day, mapping)) ?? false;
  }

  // -------------------------
  // Mutations
  // -------------------------
  Future<void> unlock(int day, int mapping) async {
    _ensureInit();
    await _prefs!.setBool(_kUnlocked(day, mapping), true);
  }

  /// Mark (day, mapping) completed and optionally auto-unlock the next step.
  /// Auto-unlock rules:
  ///  - If mapping < 3: unlock (day, mapping+1)
  ///  - If mapping == 3 and day < 5: unlock (day+1, 1)
  Future<void> complete(int day, int mapping, {bool autoUnlockNext = true}) async {
    _ensureInit();
    await _prefs!.setBool(_kCompleted(day, mapping), true);

    if (autoUnlockNext) {
      if (mapping < 3) {
        await unlock(day, mapping + 1);
      } else if (day < 5) {
        await unlock(day + 1, 1);
      }
    }
  }

  // -------------------------
  // Session helpers
  // -------------------------
  Future<void> setSessionKey(String? key) async {
    _ensureInit();
    if (key == null || key.isEmpty) {
      await _prefs!.remove(_kLastSessionKey);
    } else {
      await _prefs!.setString(_kLastSessionKey, key);
    }
  }

  String? getSessionKey() {
    _ensureInit();
    return _prefs!.getString(_kLastSessionKey);
  }

  Future<void> beginMapping(int day, int mapping) async {
    _ensureInit();
    await _prefs!.setInt(_kCurrentDay, day);
    await _prefs!.setInt(_kCurrentMapping, mapping);
    await setSessionKey('day${day}_map$mapping');
  }

  int? get currentDay {
    _ensureInit();
    return _prefs!.getInt(_kCurrentDay);
  }

  int? get currentMapping {
    _ensureInit();
    return _prefs!.getInt(_kCurrentMapping);
  }

  /// First unlocked-but-not-completed (day, mapping), or null if all done.
  Map<String, int>? firstActionableStep() {
    _ensureInit();
    for (var d = 1; d <= 5; d++) {
      for (var m = 1; m <= 3; m++) {
        if (isUnlocked(d, m) && !isCompleted(d, m)) {
          return {'day': d, 'mapping': m};
        }
      }
    }
    return null;
  }

  /// Reset all progress; re-unlocks Day 1 / Mapping 1.
  Future<void> resetAll() async {
    _ensureInit();
    final keysToRemove = <String>[];
    for (var d = 1; d <= 5; d++) {
      for (var m = 1; m <= 3; m++) {
        keysToRemove.add(_kUnlocked(d, m));
        keysToRemove.add(_kCompleted(d, m));
      }
    }
    keysToRemove.addAll([_kLastSessionKey, _kCurrentDay, _kCurrentMapping]);

    for (final k in keysToRemove) {
      await _prefs!.remove(k);
    }

    await unlock(1, 1); // default starting point
    await unlockStep('introduction'); // default starting step
  }

  // -------------------------
  // Step tracking methods
  // -------------------------

  /// Check if a step is unlocked
  bool isStepUnlocked(String stepKey) {
    _ensureInit();
    if (stepKey == 'introduction') return true; // default unlocked start
    return _prefs!.getBool(_kStepUnlocked(stepKey)) ?? false;
  }

  /// Check if a step is completed
  bool isStepCompleted(String stepKey) {
    _ensureInit();
    return _prefs!.getBool(_kStepCompleted(stepKey)) ?? false;
  }

  /// Unlock a step
  Future<void> unlockStep(String stepKey) async {
    _ensureInit();
    await _prefs!.setBool(_kStepUnlocked(stepKey), true);
  }

  /// Mark a step as completed and optionally unlock the next step
  Future<void> completeStep(String stepKey, {bool autoUnlockNext = true}) async {
    _ensureInit();
    await _prefs!.setBool(_kStepCompleted(stepKey), true);

    if (autoUnlockNext) {
      // Define step progression order
      final stepOrder = [
        'introduction',
        'step1',
        'step2_troubling_situation_map',
        'step2_troubling_situation_discussion',
        'step2_daily_thinking_modes',
        'step2_decision_mapping_discussion',
        'step2_conclusion',
        'step3', // Step 3 (5-day training) - uses existing day/mapping tracking
        'reflection_on_training',
        'done',
      ];

      final currentIndex = stepOrder.indexOf(stepKey);
      if (currentIndex >= 0 && currentIndex < stepOrder.length - 1) {
        final nextStep = stepOrder[currentIndex + 1];
        await unlockStep(nextStep);
      }
    }
  }

  /// Check if Step 2 is unlocked (any Step 2 sub-section unlocked)
  bool isStep2Unlocked() {
    return isStepUnlocked('step2_troubling_situation_map');
  }

  /// Check if Step 2 is completed (all sub-sections completed)
  bool isStep2Completed() {
    return isStepCompleted('step2_conclusion');
  }

  /// Check if Step 3 (5-day training) is unlocked
  bool isStep3Unlocked() {
    return isStepUnlocked('step3');
  }

  /// Reset all step progress
  Future<void> resetAllSteps() async {
    _ensureInit();
    final stepKeys = [
      'introduction',
      'step1',
      'step2_troubling_situation_map',
      'step2_troubling_situation_discussion',
      'step2_daily_thinking_modes',
      'step2_decision_mapping_discussion',
      'step2_conclusion',
      'step3',
      'reflection_on_training',
      'done',
    ];

    for (final key in stepKeys) {
      await _prefs!.remove(_kStepUnlocked(key));
      await _prefs!.remove(_kStepCompleted(key));
    }

    await unlockStep('introduction'); // default starting point
  }
}
