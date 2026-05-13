# app_compliance_kit

A Flutter package that helps you ship common **app-store-style compliance surfaces**: privacy/terms links, support contact, version info, account deletion entry points, and a lightweight **checklist report** your team can run during development.

---

## Important disclaimer

**This package is not legal advice.** It does not analyze your privacy practices, contracts, or regulatory obligations.

**It does not guarantee Google Play, Apple App Store, or any other marketplace approval.** Review outcomes depend on your implementation, category, region, and changing platform policies.

**This package only provides helper widgets and heuristic checklist rules.** Treat outputs as reminders for engineering and product review—not as certification.

---

## Features

| Area | What you get |
|------|----------------|
| **Compliance center** | `ComplianceCenterScreen` — grouped hub for legal, support, account, and optional debug entry |
| **Privacy policy** | `PrivacyPolicyTile` — opens your privacy URL |
| **Terms** | `TermsTile` — opens your terms / EULA URL |
| **Data deletion** | `DataDeletionTile` — opens web deletion/help URL |
| **Delete account** | `DeleteAccountScreen` + `DeleteAccountTile` — confirmation UX (you wire backend/auth) |
| **Contact support** | `ContactSupportTile` — `mailto:` support |
| **App version** | `AppVersionTile` — name/version via `package_info_plus` |
| **Open-source notices** | `OpenSourceLicensesTile` — Flutter `LicensePage` |
| **Compliance checker** | `ComplianceChecker` / `ComplianceReport` — rule-based findings from `ComplianceConfig` |
| **Debug report UI** | `ComplianceDebugScreen` — visual breakdown of checker results for QA |

Helpers: `UrlLauncherHelper`, `EmailLauncherHelper`, `AppInfoHelper`.

---

## Installation

Add `app_compliance_kit` to your `pubspec.yaml`:

```yaml
dependencies:
  app_compliance_kit: ^0.1.0
```

Or depend on a Git path during integration:

```yaml
dependencies:
  app_compliance_kit:
    path: ../app_compliance_kit
```

Then run:

```bash
flutter pub get
```

Minimum constraints match this package’s `pubspec.yaml` (`sdk` / Flutter versions).

---

## Basic usage: `ComplianceConfig` + `ComplianceCenterScreen`

Describe what your app does in relation to accounts, data, and URLs using `ComplianceConfig`. Pass it to `ComplianceCenterScreen`—tiles appear **only** when the relevant fields are set (non-empty URLs/emails, flags for account features, etc.).

```dart
import 'package:app_compliance_kit/app_compliance_kit.dart';
import 'package:flutter/material.dart';

final config = ComplianceConfig(
  appName: 'My App',
  hasAuthentication: true,
  hasAccountCreation: true,
  collectsPersonalData: true,
  privacyPolicyUrl: 'https://example.com/privacy',
  termsUrl: 'https://example.com/terms',
  deleteAccountUrl: 'https://example.com/delete-account',
  supportEmail: 'support@example.com',
  hasDeleteAccountInApp: true,
  hasContactSupport: true,
  showsAppVersion: true,
);

Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (context) => ComplianceCenterScreen(
      config: config,
      onDeleteAccount: () async {
        // Call your backend / Firebase Auth deletion here.
      },
    ),
  ),
);
```

Use **`showDebugSection: true`** during internal builds to expose the developer tile that opens `ComplianceDebugScreen`.

---

## Running `ComplianceChecker` manually

Use `ComplianceChecker.check` anywhere—tests, CI scripts (via Flutter test), logging, or debugging:

```dart
final report = ComplianceChecker.check(config: config);

if (!report.passed) {
  // Inspect report.requiredIssues and report.manualReviewIssues
}

debugPrint(report.summary);
```

`ComplianceReport.passed` is `true` when there are **no** `required` or `manualReview` severity issues (recommended items alone still allow `passed`).

---

## Showing `ComplianceDebugScreen`

Push `ComplianceDebugScreen` for a structured UI over checker results (sections for required, manual review, and recommended issues):

```dart
Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (context) => ComplianceDebugScreen(config: config),
  ),
);
```

---

## Delete account flow example

1. From `ComplianceCenterScreen`, supply **`onDeleteAccount`** so “Delete account” can navigate to `DeleteAccountScreen`.
2. Implement deletion inside your **`Future<void> Function()`**: revoke tokens, delete server-side user data, sign out, etc.
3. Optionally use **`onDeleted`** on `DeleteAccountScreen` when you construct it directly—or rely on your navigator/stack after the route pops.

Minimal pattern when opening the screen yourself:

```dart
Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (context) => DeleteAccountScreen(
      appName: config.appName,
      onConfirmDelete: () async {
        await myBackend.deleteCurrentUser();
      },
      onDeleted: () {
        // Navigate to logged-out experience, etc.
      },
    ),
  ),
);
```

The package **does not** perform Firebase or REST deletion—your callback owns side effects.

---

## Limitations

- **Heuristic rules only**: findings depend on the booleans and URLs you declare in `ComplianceConfig`; nothing here verifies your store listings or native permission strings.
- **Links & mail**: opening URLs and `mailto:` relies on the device’s handlers (`url_launcher`); failures surface as SnackBars in some tiles or silent no-ops depending on context.
- **Platform nuance**: rules intentionally simplify policies (e.g. Android vs iOS expectations); always verify against current Apple and Google documentation.
- **Children / regulated sectors**: extra obligations (Kids Category, COPPA, financial services, health, etc.) are **out of scope** for automation—use `manualReview`-style findings only as prompts.

---

## Roadmap

Ideas for future releases (not commitments):

- Optional localization / ARB-friendly strings for built-in screens.
- Extra checklist rules (behind flags) aligned with updated Play/App Store prompts.
- Widget tests / golden helpers for host apps.
- Hooks or adapters for popular analytics/crash SDK disclosures.

Contributions and feedback are welcome via your repository’s issue tracker once published.

---

## License

See the `LICENSE` file bundled with this package. Replace placeholder legal text before publishing if needed.

---

## Topics

This package lists pub.dev topics such as **compliance**, **privacy**, **settings**, **app-store**, and **play-store**—see `pubspec.yaml`.
