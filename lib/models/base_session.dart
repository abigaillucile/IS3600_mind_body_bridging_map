// lib/models/base_session.dart
/// Base abstract class for all session types.
/// Provides common fields and methods that all sessions share.
abstract class BaseSession {
  String? sessionKey;
  DateTime? timestamp;

  /// Convert session data to JSON for Firebase storage
  Map<String, dynamic> toJson();

  /// Reset all fields to initial state
  void reset();
}
