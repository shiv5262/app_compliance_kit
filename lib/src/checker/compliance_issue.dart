import '../config/compliance_platform.dart';
import 'compliance_severity.dart';

/// A single finding from [ComplianceChecker].
///
/// These checks are heuristic and informational; they do not constitute legal
/// advice or a guarantee of app store approval.
class ComplianceIssue {
  /// Creates a compliance issue.
  const ComplianceIssue({
    required this.title,
    required this.description,
    required this.severity,
    required this.platform,
    this.suggestedFix,
  });

  /// Short label for the finding.
  final String title;

  /// Explanation of why this matters and what to verify.
  final String description;

  /// How strongly this finding should weigh in review.
  final ComplianceSeverity severity;

  /// Which platform(s) the issue applies to.
  final CompliancePlatform platform;

  /// Optional concrete remediation hint (e.g. add a screen or URL).
  final String? suggestedFix;

  @override
  String toString() => 'ComplianceIssue($severity, $platform: $title)';
}
