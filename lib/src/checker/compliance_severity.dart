/// Severity of a [ComplianceIssue] returned by [ComplianceChecker].
enum ComplianceSeverity {
  /// Must be addressed before the app is likely to meet common expectations.
  required,

  /// Suggested improvement; does not block the [ComplianceReport.passed] flag.
  recommended,

  /// Needs human or policy review; treated like a blocking finding for
  /// [ComplianceReport.passed].
  manualReview,
}
