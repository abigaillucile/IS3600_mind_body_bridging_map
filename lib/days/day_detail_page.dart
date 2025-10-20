// lib/services/progress_service.dart
import 'package:shared_preferences/shared_preferences.dart';

class ProgressService {
  ProgressService._();
  static final ProgressService instance = ProgressService._();

  SharedPreferences? _prefs;

  /// Call once in main() before using the service:
  ///   await ProgressService.instance.init();
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // ---- Plan constants (adjust if your plan changes) ----
  static const int totalDays = 5;
  static const int mappingsPerDay = 3;

  // ---- Key helpers ----
  String _completeKey(int day, int mapping) => 'd${day}_m${mapping}_complete';
  String _currentKey() => 'current_mapping'; // e.g. "d2_m1"

  /// Remember which mapping the user is entering (for resume).
  Future<void> beginMapping(int day, int mapping) async {
    await init();
    await _prefs!.setString(_currentKey(), 'd${day}_m$mapping');
  }

  /// Mark a mapping finished (call after upload succeeds & before/at Summary).
  Future<void> markMappingComplete(int day, int mapping) async {
    await init();
    await _prefs!.setBool(_completeKey(day, mapping), true);
  }

  /// Has the specific mapping been completed?
  bool isMappingComplete(int day, int mapping) {
    final prefs = _prefs;
    if (prefs == null) return false;
    return prefs.getBool(_completeKey(day, mapping)) ?? false;
  }

  /// Gating rule:
  /// - Day 1 / Mapping 1 is always unlocked.
  /// - Mapping N (N>1) is unlocked if Mapping N-1 (same day) is complete.
  /// - Mapping 1 for Day D>1 is unlocked if Day D-1 / Mapping 3 is complete.
  bool isMappingUnlocked(int day, int mapping) {
    final prefs = _prefs;
    if (prefs == null) return false;

    if (day == 1 && mapping == 1) return true;

    if (mapping > 1) {
      // Needs previous mapping in the same day
      return isMappingComplete(day, mapping - 1);
    } else {
      // mapping == 1, needs last mapping of previous day
      final prevDay = day - 1;
      if (prevDay < 1) return false;
      return isMappingComplete(prevDay, mappingsPerDay);
    }
  }

  /// Returns something like "d2_m1" or null if none recorded.
  String? getCurrentMapping() {
    final prefs = _prefs;
    if (prefs == null) return null;
    return prefs.getString(_currentKey());
  }

  /// Clear all local progress (use for a global reset/sign-out).
  Future<void> resetAll() async {
    await init();
    await _prefs!.remove(_currentKey());
    for (var d = 1; d <= totalDays; d++) {
      for (var m = 1; m <= mappingsPerDay; m++) {
        await _prefs!.remove(_completeKey(d, m));
      }
    }
  }
}
