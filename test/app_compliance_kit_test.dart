import 'package:flutter_test/flutter_test.dart';

import 'package:app_compliance_kit/app_compliance_kit.dart';

void main() {
  group('ComplianceChecker', () {
    test('1. a fully valid config should pass with no issues', () {
      final report = ComplianceChecker.check(
        config: const ComplianceConfig(
          appName: 'Valid App',
          collectsPersonalData: false,
          hasAccountCreation: false,
          privacyPolicyUrl: 'https://example.com/privacy',
          supportEmail: 'support@example.com',
          showsAppVersion: true,
        ),
      );

      expect(report.issues, isEmpty);
      expect(report.passed, isTrue);
    });

    test(
      '2. collectsPersonalData=true without privacyPolicyUrl creates required issue',
      () {
        final report = ComplianceChecker.check(
          config: const ComplianceConfig(
            appName: 'Test',
            collectsPersonalData: true,
          ),
        );

        final privacyIssues = report.requiredIssues.where(
          (i) => i.title == 'Privacy policy URL missing',
        );
        expect(privacyIssues, hasLength(1));
        expect(privacyIssues.single.severity, ComplianceSeverity.required);
        expect(privacyIssues.single.platform, CompliancePlatform.both);
      },
    );

    test(
      '3. hasAccountCreation=true without hasDeleteAccountInApp creates required issue',
      () {
        final report = ComplianceChecker.check(
          config: const ComplianceConfig(
            appName: 'Test',
            hasAccountCreation: true,
            hasDeleteAccountInApp: false,
            deleteAccountUrl: 'https://example.com/delete',
            supportEmail: 'support@example.com',
            showsAppVersion: true,
          ),
        );

        final deletionIssues = report.requiredIssues.where(
          (i) => i.title == 'In-app account deletion not enabled',
        );
        expect(deletionIssues, hasLength(1));
        expect(deletionIssues.single.platform, CompliancePlatform.both);
      },
    );

    test(
      '4. hasAccountCreation=true without deleteAccountUrl creates Android required issue',
      () {
        final report = ComplianceChecker.check(
          config: const ComplianceConfig(
            appName: 'Test',
            hasAccountCreation: true,
            hasDeleteAccountInApp: true,
            supportEmail: 'support@example.com',
            showsAppVersion: true,
          ),
        );

        final androidUrlIssues = report.requiredIssues.where(
          (i) => i.title == 'Account deletion URL missing (Android)',
        );
        expect(androidUrlIssues, hasLength(1));
        expect(androidUrlIssues.single.platform, CompliancePlatform.android);
      },
    );

    test(
      '5. missing supportEmail and hasContactSupport=false creates recommended issue',
      () {
        final report = ComplianceChecker.check(
          config: const ComplianceConfig(
            appName: 'Test',
            hasContactSupport: false,
            showsAppVersion: true,
          ),
        );

        final supportIssues = report.recommendedIssues.where(
          (i) => i.title == 'No obvious support contact',
        );
        expect(supportIssues, hasLength(1));
        expect(supportIssues.single.platform, CompliancePlatform.both);
      },
    );

    test('6. showsAppVersion=false creates recommended issue', () {
      final report = ComplianceChecker.check(
        config: const ComplianceConfig(
          appName: 'Test',
          supportEmail: 'support@example.com',
          showsAppVersion: false,
        ),
      );

      final versionIssues = report.recommendedIssues.where(
        (i) => i.title == 'App version not shown to users',
      );
      expect(versionIssues, hasLength(1));
    });

    test('7. targetsChildren=true creates manualReview issue', () {
      final report = ComplianceChecker.check(
        config: const ComplianceConfig(
          appName: 'Kids App',
          targetsChildren: true,
          privacyPolicyUrl: 'https://example.com/privacy',
          supportEmail: 'support@example.com',
          showsAppVersion: true,
        ),
      );

      final kidsIssues = report.manualReviewIssues.where(
        (i) => i.title == 'Apps directed at children need extra review',
      );
      expect(kidsIssues, hasLength(1));
      expect(kidsIssues.single.platform, CompliancePlatform.both);
    });

    test(
      '8. sensitive capabilities create recommended permission explanation issues',
      () {
        final report = ComplianceChecker.check(
          config: const ComplianceConfig(
            appName: 'Test',
            usesLocation: true,
            usesCamera: true,
            usesMicrophone: true,
            usesNotifications: true,
            supportEmail: 'support@example.com',
            showsAppVersion: true,
          ),
        );

        final permissionTitles =
            report.recommendedIssues.map((i) => i.title).toSet();

        expect(
          permissionTitles,
          containsAll(<String>[
            'Clarify location permission usage',
            'Clarify camera permission usage',
            'Clarify microphone permission usage',
            'Clarify notification permission usage',
          ]),
        );
      },
    );

    test(
      '9. ComplianceReport.passed is false when required or manualReview issues exist',
      () {
        final requiredReport = ComplianceChecker.check(
          config: const ComplianceConfig(
            appName: 'Test',
            collectsPersonalData: true,
          ),
        );
        expect(requiredReport.passed, isFalse);

        final manualReport = ComplianceChecker.check(
          config: const ComplianceConfig(
            appName: 'Kids',
            targetsChildren: true,
            privacyPolicyUrl: 'https://example.com/privacy',
            supportEmail: 'support@example.com',
            showsAppVersion: true,
          ),
        );
        expect(manualReport.passed, isFalse);
      },
    );

    test(
      '10. ComplianceReport.passed is still true when only recommended issues exist',
      () {
        final report = ComplianceChecker.check(
          config: const ComplianceConfig(
            appName: 'Test',
            supportEmail: 'support@example.com',
            showsAppVersion: false,
          ),
        );

        expect(report.recommendedIssues, isNotEmpty);
        expect(report.requiredIssues, isEmpty);
        expect(report.manualReviewIssues, isEmpty);
        expect(report.passed, isTrue);
      },
    );
  });
}
