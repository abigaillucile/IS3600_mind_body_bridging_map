// lib/services/progress_service.dart
import 'package:shared_preferences/shared_preferences.dart';

/// Tracks local progress for the 5-day x 3-mapping flow using SharedPreferences.
/// - Unlock/complete per (day, mapping)
/// - Persist a last-session key (e.g. "day2_map3") for resume
/// - Sensible defaults: Day 1 / Mapping 1 is unlocked by default; all others locked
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

  // -------------------------
  // Defaults / Guards
  // -------------------------
  void _ensureInit() {
    if (_prefs == null) {
      throw StateError(
        'ProgressService not initialized. Call await ProgressService.instance.init() in main() before use.',
      );
    }
  }

  /// Returns true if (day, mapping) is unlocked.
  /// By default, Day 1 / Mapping 1 is unlocked (first step of the whole program).
  bool isUnlocked(int day, int mapping) {
    _ensureInit();
    if (day == 1 && mapping == 1) return true;
    return _prefs!.getBool(_kUnlocked(day, mapping)) ?? false;
  }

  /// Returns true if (day, mapping) is completed.
  bool isCompleted(int day, int mapping) {
    _ensureInit();
    return _prefs!.getBool(_kCompleted(day, mapping)) ?? false;
  }

  /// Unlock a specific (day, mapping).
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
  // Resume / Session key
  // -------------------------
  /// Store something like "day2_map3" while a mapping flow is in progress,
  /// so you can resume later.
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

  /// Convenience: call when the user taps a Mapping card to begin.
  /// This stores the "current" selection and a sessionKey for resume.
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

  /// Clear the "current" selection and last session key.
  Future<void> clearCurrentSelection() async {
    _ensureInit();
    await _prefs!.remove(_kCurrentDay);
    await _prefs!.remove(_kCurrentMapping);
    await _prefs!.remove(_kLastSessionKey);
  }

  // -------------------------
  // Utilities
  // -------------------------

  /// Returns the first (day, mapping) that is unlocked but not completed.
  /// If everything finished, returns null.
  /// Useful to auto-scroll / auto-resume the next actionable step.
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

  /// Nukes all progress (use with caution, e.g., for a "Reset all" dev tool).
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

    // Re-establish default: Day 1 / Mapping 1 unlocked
    await unlock(1, 1);
  }
}
