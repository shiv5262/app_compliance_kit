import '../config/compliance_config.dart';
import '../config/compliance_platform.dart';
import 'compliance_issue.dart';
import 'compliance_report.dart';
import 'compliance_severity.dart';

/// Runs heuristic checks against a [ComplianceConfig].
///
/// **Disclaimer:** This checker provides practical reminders only. It does not
/// guarantee legal compliance, privacy law conformance, or approval by Apple,
/// Google, or any other app store or regulator. Always review current store
/// guidelines and consult qualified counsel when appropriate.
class ComplianceChecker {
  ComplianceChecker._();

  /// Evaluates [config] and returns a [ComplianceReport] with any findings.
  static ComplianceReport check({required ComplianceConfig config}) {
    final issues = <ComplianceIssue>[];

    _rulePrivacyPolicy(config, issues);
    _ruleInAppAccountDeletion(config, issues);
    _ruleAndroidDeleteAccountUrl(config, issues);
    _ruleSupportContact(config, issues);
    _ruleAppVersionVisibility(config, issues);
    _rulePermissionRationale(config, issues);
    _ruleChildrenAudience(config, issues);

    return ComplianceReport(issues: issues);
  }

  static bool _isBlank(String? value) => value == null || value.trim().isEmpty;

  static void _rulePrivacyPolicy(
    ComplianceConfig config,
    List<ComplianceIssue> issues,
  ) {
    if (!config.collectsPersonalData) return;
    if (!_isBlank(config.privacyPolicyUrl)) return;
    issues.add(
      const ComplianceIssue(
        title: 'Privacy policy URL missing',
        description:
            'Apps that collect personal or sensitive data are generally '
            'expected to provide an accessible privacy policy. Add a valid '
            'public URL where users can read it.',
        severity: ComplianceSeverity.required,
        platform: CompliancePlatform.both,
        suggestedFix:
            'Set [ComplianceConfig.privacyPolicyUrl] to your published '
            'privacy policy (HTTPS recommended).',
      ),
    );
  }

  static void _ruleInAppAccountDeletion(
    ComplianceConfig config,
    List<ComplianceIssue> issues,
  ) {
    if (!config.hasAccountCreation) return;
    if (config.hasDeleteAccountInApp) return;
    issues.add(
      const ComplianceIssue(
        title: 'In-app account deletion not enabled',
        description:
            'When users can create accounts, stores typically expect a '
            'straightforward way to delete the account from within the app.',
        severity: ComplianceSeverity.required,
        platform: CompliancePlatform.both,
        suggestedFix: 'Implement account deletion in the app and set '
            '[ComplianceConfig.hasDeleteAccountInApp] to true when available.',
      ),
    );
  }

  static void _ruleAndroidDeleteAccountUrl(
    ComplianceConfig config,
    List<ComplianceIssue> issues,
  ) {
    if (!config.hasAccountCreation) return;
    if (!_isBlank(config.deleteAccountUrl)) return;
    issues.add(
      const ComplianceIssue(
        title: 'Account deletion URL missing (Android)',
        description:
            'Google Play policies often require a web-accessible path for '
            'account deletion requests when applicable. Verify against current '
            'Play Console requirements.',
        severity: ComplianceSeverity.required,
        platform: CompliancePlatform.android,
        suggestedFix:
            'Provide [ComplianceConfig.deleteAccountUrl] pointing to account '
            'deletion help or a web flow, if required for your app category.',
      ),
    );
  }

  static void _ruleSupportContact(
    ComplianceConfig config,
    List<ComplianceIssue> issues,
  ) {
    if (!_isBlank(config.supportEmail)) return;
    if (config.hasContactSupport) return;
    issues.add(
      const ComplianceIssue(
        title: 'No obvious support contact',
        description:
            'Users should be able to reach you for support or compliance '
            'questions. A dedicated email or in-app contact improves trust '
            'and review outcomes.',
        severity: ComplianceSeverity.recommended,
        platform: CompliancePlatform.both,
        suggestedFix: 'Set [ComplianceConfig.supportEmail] or enable '
            '[ComplianceConfig.hasContactSupport] with a visible contact path.',
      ),
    );
  }

  static void _ruleAppVersionVisibility(
    ComplianceConfig config,
    List<ComplianceIssue> issues,
  ) {
    if (config.showsAppVersion) return;
    issues.add(
      const ComplianceIssue(
        title: 'App version not shown to users',
        description:
            'Displaying the app version (and often build number) helps users '
            'and support teams diagnose issues and aligns with common review '
            'expectations for settings or about screens.',
        severity: ComplianceSeverity.recommended,
        platform: CompliancePlatform.both,
        suggestedFix:
            'Surface version info in settings or an about screen and set '
            '[ComplianceConfig.showsAppVersion] to true.',
      ),
    );
  }

  static void _rulePermissionRationale(
    ComplianceConfig config,
    List<ComplianceIssue> issues,
  ) {
    void addPermissionIssue(String capability, String usageNoun) {
      issues.add(
        ComplianceIssue(
          title: 'Clarify $capability permission usage',
          description:
              'When your app requests $usageNoun access, platform guidelines '
              'expect a clear, specific explanation before or at the time of '
              'the system permission prompt (and in store listings as needed).',
          severity: ComplianceSeverity.recommended,
          platform: CompliancePlatform.both,
          suggestedFix:
              'Add pre-permission UI and App Store / Play listing text that '
              'explains why $capability is needed and how it benefits the user.',
        ),
      );
    }

    if (config.usesLocation) {
      addPermissionIssue('location', 'location');
    }
    if (config.usesCamera) {
      addPermissionIssue('camera', 'camera');
    }
    if (config.usesMicrophone) {
      addPermissionIssue('microphone', 'microphone');
    }
    if (config.usesNotifications) {
      addPermissionIssue('notification', 'notifications');
    }
  }

  static void _ruleChildrenAudience(
    ComplianceConfig config,
    List<ComplianceIssue> issues,
  ) {
    if (!config.targetsChildren) return;
    issues.add(
      const ComplianceIssue(
        title: 'Apps directed at children need extra review',
        description:
            'Child-directed or mixed-audience apps may trigger additional '
            'store rules (e.g. data collection, ads, parental controls). '
            'Verify COPPA, GDPR-K, Apple Kids Category, and Play Families '
            'requirements as applicable.',
        severity: ComplianceSeverity.manualReview,
        platform: CompliancePlatform.both,
        suggestedFix:
            'Complete store-specific kids / family questionnaires and consult '
            'policies for data, ads, and age-appropriate design.',
      ),
    );
  }
}
