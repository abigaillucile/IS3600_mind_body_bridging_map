// lib/config/app_config.dart

/// Central place for environment-specific configuration.
/// For now we just keep the AWS API base URL here.
class AppConfig {
  /// Base URL for your AWS API Gateway.
  ///
  /// Example once you have it:
  ///   https://abc123.execute-api.us-west-2.amazonaws.com/prod
  ///
  /// For now, leave this as a placeholder string.
  static const String apiBaseUrl = 'https://YOUR_API_GATEWAY_URL_HERE';
}
