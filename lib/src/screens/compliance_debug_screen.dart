import 'package:flutter/material.dart';

import '../checker/compliance_checker.dart';
import '../checker/compliance_issue.dart';
import '../checker/compliance_severity.dart';
import '../config/compliance_config.dart';
import '../config/compliance_platform.dart';

/// Developer-oriented checklist view for [ComplianceChecker] results.
///
/// Intended for internal QA; heuristic output only—not legal advice.
class ComplianceDebugScreen extends StatelessWidget {
  /// Creates a screen that evaluates [config] with [ComplianceChecker].
  const ComplianceDebugScreen({
    super.key,
    required this.config,
  });

  /// Configuration evaluated by [ComplianceChecker].
  final ComplianceConfig config;

  @override
  Widget build(BuildContext context) {
    final report = ComplianceChecker.check(config: config);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Compliance Report'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _OverallStatus(passed: report.passed),
          const SizedBox(height: 24),
          _IssueSection(
            title: 'Required Issues',
            issues: report.requiredIssues,
          ),
          const SizedBox(height: 20),
          _IssueSection(
            title: 'Manual Review',
            issues: report.manualReviewIssues,
          ),
          const SizedBox(height: 20),
          _IssueSection(
            title: 'Recommended Improvements',
            issues: report.recommendedIssues,
          ),
          const SizedBox(height: 24),
          Text(
            'This report is a helper checklist only. It is not legal advice '
            'and does not guarantee Google Play or App Store approval.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  height: 1.4,
                ),
          ),
        ],
      ),
    );
  }
}

class _OverallStatus extends StatelessWidget {
  const _OverallStatus({required this.passed});

  final bool passed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final icon = passed
        ? Icon(
            Icons.check_circle_rounded,
            size: 44,
            color: Colors.green.shade700,
          )
        : Icon(
            Icons.warning_amber_rounded,
            size: 44,
            color: colorScheme.error,
          );

    final message = passed ? 'No blocking issues found' : 'Action needed';

    final bg = passed
        ? colorScheme.primaryContainer.withValues(alpha: 0.55)
        : colorScheme.errorContainer.withValues(alpha: 0.45);

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            icon,
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IssueSection extends StatelessWidget {
  const _IssueSection({
    required this.title,
    required this.issues,
  });

  final String title;
  final List<ComplianceIssue> issues;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        if (issues.isEmpty)
          const _SectionEmptyHint()
        else
          ...issues.map(_IssueCard.new),
      ],
    );
  }
}

class _SectionEmptyHint extends StatelessWidget {
  const _SectionEmptyHint();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.check_circle_outline_rounded,
          size: 18,
          color: Colors.green.shade700,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            'None — nothing to show here.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _IssueCard extends StatelessWidget {
  const _IssueCard(this.issue);

  final ComplianceIssue issue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      color: colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              issue.title,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              issue.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.35,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _MetaChip(
                  label: 'Platform',
                  value: _platformLabel(issue.platform),
                ),
                _MetaChip(
                  label: 'Severity',
                  value: _severityLabel(issue.severity),
                ),
              ],
            ),
            if (issue.suggestedFix != null) ...[
              const SizedBox(height: 12),
              Text(
                'Suggested fix',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                issue.suggestedFix!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(999),
      ),
      child: RichText(
        text: TextSpan(
          style: theme.textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
          children: [
            TextSpan(text: '$label: '),
            TextSpan(
              text: value,
              style: theme.textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _platformLabel(CompliancePlatform platform) {
  switch (platform) {
    case CompliancePlatform.android:
      return 'Android';
    case CompliancePlatform.ios:
      return 'iOS';
    case CompliancePlatform.both:
      return 'Android & iOS';
  }
}

String _severityLabel(ComplianceSeverity severity) {
  switch (severity) {
    case ComplianceSeverity.required:
      return 'Required';
    case ComplianceSeverity.recommended:
      return 'Recommended';
    case ComplianceSeverity.manualReview:
      return 'Manual review';
  }
}
