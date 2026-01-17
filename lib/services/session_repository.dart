// lib/services/session_repository.dart
import 'package:flutter/foundation.dart';
import 'package:attempt1/models/decision_session.dart';
import 'package:attempt1/services/aws_api_service.dart';

// note: This writes everything once. If you later add Map 3 or more fields, just extend payload.
class SessionRepository {
  SessionRepository._();
  static final SessionRepository instance = SessionRepository._();

  // ⛔ Removed FirebaseFirestore and FirebaseAuth dependencies
  // final _db = FirebaseFirestore.instance;
  // final _auth = FirebaseAuth.instance;

  /// Creates a new session payload and (in the AWS version) would send it
  /// to an AWS backend.
  ///
  /// Returns a synthetic "session ID" string so existing callers still work.
  Future<String> submitCurrentSession() async {
    final session = DecisionSession.instance;

    final startedAt = session.timestamp ?? DateTime.now();

    // Build a plain JSON-like payload, no Firebase Timestamp/FieldValue types.
    final payload = {
      'decisionText': session.decisionText,
      'startedAt': startedAt.toIso8601String(),
      'completedAt': DateTime.now().toIso8601String(),
      'thoughts1': session.thoughts1,
      'thoughts2': session.thoughts2,
      'reflections': session.reflections, // stored as a nested map
      // Room to grow:
      'mapCount': 2,
      'appVersion': null,
      'platform': null,
    };

    // ⛔ Old Firestore-based code (removed):
    //
    // final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user!;
    // final uid = user.uid;
    //
    // final docRef = _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('sessions')
    //     .doc(); // auto-ID
    //
    // await docRef.set(payload, SetOptions(merge: false));
    // return docRef.id;

    // ✅ New stub: log what we would send to AWS.
    debugPrint(
      'SessionRepository.submitCurrentSession → would POST to '
      '${AwsApiService.instance.baseUrl}/sessions',
    );
    debugPrint('Payload: $payload');

    // Return a synthetic ID so existing code that awaits this still works.
    return 'local-${DateTime.now().millisecondsSinceEpoch}';
  }
}
