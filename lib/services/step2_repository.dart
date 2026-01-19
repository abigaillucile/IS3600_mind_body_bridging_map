// lib/services/step2_repository.dart
/// Repository for Step 2 Firebase operations.
/// 
/// Structure (matches Step 3 pattern):
/// users/{userId}/step2_sessions/{sessionId}/troubling_situation_sessions/{docId}
/// users/{userId}/step2_sessions/{sessionId}/troubling_situation_discussions/{docId}
/// users/{userId}/step2_sessions/{sessionId}/daily_thinking_modes_sessions/{docId}
/// users/{userId}/step2_sessions/{sessionId}/decision_mapping_discussions/{docId}
/// 
/// Usage: When each sub-section completes (summary page shown), call the
/// appropriate submit method to push data to Firebase.

import 'package:flutter/foundation.dart';
// TODO: Uncomment when Firebase is re-enabled
// import 'package:firebase_core/firebase_core.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

import 'package:attempt1/models/troubling_situation_session.dart';
import 'package:attempt1/models/troubling_situation_discussion.dart';
import 'package:attempt1/models/daily_thinking_modes_session.dart';
import 'package:attempt1/models/decision_mapping_discussion.dart';

class Step2Repository {
  Step2Repository._();
  static final Step2Repository instance = Step2Repository._();

  // TODO: Uncomment when Firebase is re-enabled
  // final _db = FirebaseFirestore.instance;
  // final _auth = FirebaseAuth.instance;

  /// Get or create a Step 2 session document ID.
  /// Call this when Step 2 starts to initialize the session.
  /// Structure: users/{userId}/step2_sessions/{sessionId}
  Future<String> getOrCreateSessionId() async {
    // TODO: Uncomment when Firebase is re-enabled
    // final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user!;
    // final uid = user.uid;
    // 
    // // Check if user already has an active Step 2 session
    // final existingSessions = await _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .where('completed', isEqualTo: false)
    //     .limit(1)
    //     .get();
    // 
    // if (existingSessions.docs.isNotEmpty) {
    //   return existingSessions.docs.first.id;
    // }
    // 
    // // Create new session document under users/{userId}/step2_sessions/{sessionId}
    // final sessionRef = _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc();
    // await sessionRef.set({
    //   'userId': uid,
    //   'startedAt': FieldValue.serverTimestamp(),
    //   'completed': false,
    //   'completedSections': [],
    // });
    // return sessionRef.id;

    // Stub for now
    debugPrint('Step2Repository.getOrCreateSessionId → would create/get session at users/{userId}/step2_sessions/{sessionId}');
    return 'step2-session-${DateTime.now().millisecondsSinceEpoch}';
  }

  /// Submit Troubling Situation Map Flow data.
  /// Call this when Troubling Situation Summary page is shown.
  /// Structure: users/{userId}/step2_sessions/{sessionId}/troubling_situation_sessions/{docId}
  Future<String> submitTroublingSituationSession(String sessionId) async {
    final session = TroublingSituationSession.instance;
    final payload = session.toJson();
    payload['completedAt'] = DateTime.now().toIso8601String();

    // TODO: Uncomment when Firebase is re-enabled
    // final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user!;
    // final uid = user.uid;
    // 
    // // Set userId and parentSessionId in payload
    // payload['userId'] = uid;
    // payload['parentSessionId'] = sessionId;
    // 
    // final docRef = _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc(sessionId)
    //     .collection('troubling_situation_sessions')
    //     .doc(); // auto-ID
    // 
    // await docRef.set(payload);
    // 
    // // Update session document to mark this section as complete
    // await _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc(sessionId)
    //     .update({
    //   'completedSections': FieldValue.arrayUnion(['troubling_situation_map']),
    // });
    // 
    // return docRef.id;

    debugPrint('Step2Repository.submitTroublingSituationSession → would POST to '
        'users/{userId}/step2_sessions/$sessionId/troubling_situation_sessions');
    debugPrint('Payload: $payload');
    return 'troubling-session-${DateTime.now().millisecondsSinceEpoch}';
  }

  /// Submit Troubling Situation Discussion data.
  /// Call this when Troubling Situation Discussion Conclusion page is shown.
  /// Structure: users/{userId}/step2_sessions/{sessionId}/troubling_situation_discussions/{docId}
  Future<String> submitTroublingSituationDiscussion(String sessionId) async {
    final discussion = TroublingSituationDiscussion.instance;
    final payload = discussion.toJson();
    payload['completedAt'] = DateTime.now().toIso8601String();

    // TODO: Uncomment when Firebase is re-enabled
    // final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user!;
    // final uid = user.uid;
    // 
    // // Set userId and parentSessionId in payload
    // payload['userId'] = uid;
    // payload['parentSessionId'] = sessionId;
    // 
    // final docRef = _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc(sessionId)
    //     .collection('troubling_situation_discussions')
    //     .doc(); // auto-ID
    // 
    // await docRef.set(payload);
    // 
    // // Update session document
    // await _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc(sessionId)
    //     .update({
    //   'completedSections': FieldValue.arrayUnion(['troubling_situation_discussion']),
    // });
    // 
    // return docRef.id;

    debugPrint('Step2Repository.submitTroublingSituationDiscussion → would POST to '
        'users/{userId}/step2_sessions/$sessionId/troubling_situation_discussions');
    debugPrint('Payload: $payload');
    return 'troubling-discussion-${DateTime.now().millisecondsSinceEpoch}';
  }

  /// Submit Daily Thinking Modes Session data.
  /// Call this when Daily Thinking Modes Summary page is shown.
  /// Structure: users/{userId}/step2_sessions/{sessionId}/daily_thinking_modes_sessions/{docId}
  Future<String> submitDailyThinkingModesSession(String sessionId) async {
    final session = DailyThinkingModesSession.instance;
    final payload = session.toJson();
    payload['completedAt'] = DateTime.now().toIso8601String();

    // TODO: Uncomment when Firebase is re-enabled
    // final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user!;
    // final uid = user.uid;
    // 
    // // Set userId and parentSessionId in payload
    // payload['userId'] = uid;
    // payload['parentSessionId'] = sessionId;
    // 
    // final docRef = _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc(sessionId)
    //     .collection('daily_thinking_modes_sessions')
    //     .doc(); // auto-ID
    // 
    // await docRef.set(payload);
    // 
    // // Update session document
    // await _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc(sessionId)
    //     .update({
    //   'completedSections': FieldValue.arrayUnion(['daily_thinking_modes']),
    // });
    // 
    // return docRef.id;

    debugPrint('Step2Repository.submitDailyThinkingModesSession → would POST to '
        'users/{userId}/step2_sessions/$sessionId/daily_thinking_modes_sessions');
    debugPrint('Payload: $payload');
    return 'daily-thinking-${DateTime.now().millisecondsSinceEpoch}';
  }

  /// Submit Decision Mapping Discussion data.
  /// Call this when Decision Mapping Discussion Conclusion page is shown.
  /// Structure: users/{userId}/step2_sessions/{sessionId}/decision_mapping_discussions/{docId}
  Future<String> submitDecisionMappingDiscussion(String sessionId) async {
    final discussion = DecisionMappingDiscussion.instance;
    final payload = discussion.toJson();
    payload['completedAt'] = DateTime.now().toIso8601String();

    // TODO: Uncomment when Firebase is re-enabled
    // final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user!;
    // final uid = user.uid;
    // 
    // // Set userId and parentSessionId in payload
    // payload['userId'] = uid;
    // payload['parentSessionId'] = sessionId;
    // 
    // final docRef = _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc(sessionId)
    //     .collection('decision_mapping_discussions')
    //     .doc(); // auto-ID
    // 
    // await docRef.set(payload);
    // 
    // // Update session document
    // await _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc(sessionId)
    //     .update({
    //   'completedSections': FieldValue.arrayUnion(['decision_mapping_discussion']),
    // });
    // 
    // // Check if all sections are complete
    // final sessionDoc = await _db
    //     .collection('users')
    //     .doc(uid)
    //     .collection('step2_sessions')
    //     .doc(sessionId)
    //     .get();
    // final completedSections = List<String>.from(sessionDoc.data()?['completedSections'] ?? []);
    // if (completedSections.length == 4) {
    //   await _db
    //       .collection('users')
    //       .doc(uid)
    //       .collection('step2_sessions')
    //       .doc(sessionId)
    //       .update({
    //     'completed': true,
    //     'completedAt': FieldValue.serverTimestamp(),
    //   });
    // }
    // 
    // return docRef.id;

    debugPrint('Step2Repository.submitDecisionMappingDiscussion → would POST to '
        'users/{userId}/step2_sessions/$sessionId/decision_mapping_discussions');
    debugPrint('Payload: $payload');
    return 'decision-discussion-${DateTime.now().millisecondsSinceEpoch}';
  }
}
