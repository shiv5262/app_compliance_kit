/// Target platform context for a [ComplianceIssue].
enum CompliancePlatform {
  /// Google Play / Android-specific guidance.
  android,

  /// Apple App Store / iOS-specific guidance.
  ios,

  /// Applies to both Android and iOS.
  both,
}
