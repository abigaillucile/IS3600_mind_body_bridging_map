// lib/services/session_repository.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:attempt1/models/decision_session.dart';


// note: This writes everything once. If you later add Map 3 or more fields, just extend payload.
class SessionRepository {
  SessionRepository._();
  static final SessionRepository instance = SessionRepository._();

  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  /// Creates a new session doc and writes the entire singleton payload.
  /// Returns the created document ID.
  Future<String> submitCurrentSession() async {
    final user = _auth.currentUser ?? (await _auth.signInAnonymously()).user!;
    final uid = user.uid;

    final session = DecisionSession.instance;

    final startedAt = session.timestamp ?? DateTime.now();

    final payload = {
      'decisionText': session.decisionText,
      'startedAt': Timestamp.fromDate(startedAt),
      'completedAt': FieldValue.serverTimestamp(),
      'thoughts1': session.thoughts1,
      'thoughts2': session.thoughts2,
      'reflections': session.reflections, // stored as a nested map
      // Room to grow:
      'mapCount': 2,
      'appVersion': null,
      'platform': null,
    };

    final docRef = _db
        .collection('users')
        .doc(uid)
        .collection('sessions')
        .doc(); // auto-ID

    await docRef.set(payload, SetOptions(merge: false));
    return docRef.id;
  }
}


