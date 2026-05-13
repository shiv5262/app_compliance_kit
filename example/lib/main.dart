import 'package:app_compliance_kit/app_compliance_kit.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const ExampleApp());
}

/// Sample [ComplianceConfig] for demos and console checks.
const ComplianceConfig kExampleComplianceConfig = ComplianceConfig(
  appName: 'Factory Manager',
  hasAuthentication: true,
  hasAccountCreation: true,
  collectsPersonalData: true,
  usesLocation: true,
  usesCamera: true,
  usesNotifications: true,
  privacyPolicyUrl: 'https://example.com/privacy',
  termsUrl: 'https://example.com/terms',
  deleteAccountUrl: 'https://example.com/delete-account',
  supportEmail: 'support@example.com',
  hasDeleteAccountInApp: true,
  showsAppVersion: true,
  hasContactSupport: true,
  hasDataDeletionRequest: true,
);

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Compliance Kit Example',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: messengerKey,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(messengerKey: ExampleApp.messengerKey),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.messengerKey});

  final GlobalKey<ScaffoldMessengerState> messengerKey;

  Future<void> _fakeDeleteAccount() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    messengerKey.currentState?.showSnackBar(
      const SnackBar(
        content: Text('Account deletion completed (demo).'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _openComplianceCenter(BuildContext context) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => ComplianceCenterScreen(
          config: kExampleComplianceConfig,
          showDebugSection: true,
          onDeleteAccount: _fakeDeleteAccount,
        ),
      ),
    );
  }

  void _openDebugReport(BuildContext context) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) =>
            const ComplianceDebugScreen(config: kExampleComplianceConfig),
      ),
    );
  }

  void _runCheckerInConsole() {
    final report = ComplianceChecker.check(config: kExampleComplianceConfig);
    debugPrint('');
    debugPrint('--- ComplianceChecker.run (example) ---');
    debugPrint(report.summary);
    debugPrint('Issues (${report.issues.length}):');
    for (final issue in report.issues) {
      debugPrint(
        '  [${issue.severity.name} · ${issue.platform.name}] ${issue.title}',
      );
    }
    debugPrint('----------------------------------------');
    debugPrint('');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('App Compliance Kit Example')),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Explore compliance screens and the heuristic checker.',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sample app: ${kExampleComplianceConfig.appName}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 28),
                  FilledButton.icon(
                    onPressed: () => _openComplianceCenter(context),
                    icon: const Icon(Icons.dashboard_customize_outlined),
                    label: const Text('Open Compliance Center'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.tonalIcon(
                    onPressed: () => _openDebugReport(context),
                    icon: const Icon(Icons.fact_check_outlined),
                    label: const Text('Open Compliance Debug Report'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: _runCheckerInConsole,
                    icon: const Icon(Icons.terminal_outlined),
                    label: const Text('Run Checker in Console'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Tip: after starting the app with flutter run, use '
                    '"Run Checker in Console" and read debug output in the '
                    'terminal.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
