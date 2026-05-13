import 'compliance_issue.dart';
import 'compliance_severity.dart';

/// Aggregated output of [ComplianceChecker.check].
///
/// Use [passed] for a quick signal; always review [issues] and store policies.
class ComplianceReport {
  /// Creates a report from the given [issues].
  const ComplianceReport({required this.issues});

  /// All findings from the compliance pass.
  final List<ComplianceIssue> issues;

  /// True when there are no [ComplianceSeverity.required] or
  /// [ComplianceSeverity.manualReview] issues.
  ///
  /// [ComplianceSeverity.recommended] items do not affect this flag.
  bool get passed => requiredIssues.isEmpty && manualReviewIssues.isEmpty;

  /// Issues that should be treated as blocking until addressed.
  List<ComplianceIssue> get requiredIssues =>
      issues.where((i) => i.severity == ComplianceSeverity.required).toList();

  /// Non-blocking suggestions for improvement.
  List<ComplianceIssue> get recommendedIssues => issues
      .where((i) => i.severity == ComplianceSeverity.recommended)
      .toList();

  /// Items that need policy or legal review beyond automated checks.
  List<ComplianceIssue> get manualReviewIssues => issues
      .where((i) => i.severity == ComplianceSeverity.manualReview)
      .toList();

  /// A concise human-readable overview of results.
  String get summary {
    if (issues.isEmpty) {
      return 'Compliance check: no automated findings.';
    }
    final buf = StringBuffer('Compliance check: ${issues.length} finding(s). ');
    buf.write('${requiredIssues.length} required, ');
    buf.write('${recommendedIssues.length} recommended, ');
    buf.write('${manualReviewIssues.length} manual review. ');
    buf.write(passed
        ? 'No blocking items by these rules.'
        : 'Review required or manual-review items before release.');
    return buf.toString();
  }
}
