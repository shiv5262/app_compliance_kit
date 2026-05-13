import 'package:flutter/material.dart';

import '../config/compliance_config.dart';
import '../widgets/app_version_tile.dart';
import '../widgets/compliance_tile.dart';
import '../widgets/contact_support_tile.dart';
import '../widgets/data_deletion_tile.dart';
import '../widgets/delete_account_tile.dart';
import '../widgets/open_source_licenses_tile.dart';
import '../widgets/privacy_policy_tile.dart';
import '../widgets/terms_tile.dart';
import 'compliance_debug_screen.dart';
import 'delete_account_screen.dart';

/// Hub screen linking compliance tiles (legal, support, account deletion, etc.).
///
/// Tiles render only when the relevant [ComplianceConfig] fields are set.
class ComplianceCenterScreen extends StatelessWidget {
  /// Creates a compliance center for [config].
  const ComplianceCenterScreen({
    super.key,
    required this.config,
    this.onDeleteAccount,
    this.title = 'Compliance & Legal',
    this.showDebugSection = false,
    this.padding = const EdgeInsets.all(16),
  });

  /// App capabilities and policy URLs used to decide which tiles to show.
  final ComplianceConfig config;

  /// When non-null, [DeleteAccountTile] opens [DeleteAccountScreen] and runs
  /// this after the user confirms.
  final Future<void> Function()? onDeleteAccount;

  /// [AppBar] title.
  final String title;

  /// When true, adds a developer-only section with [ComplianceDebugScreen].
  final bool showDebugSection;

  /// Padding around the scrollable content.
  final EdgeInsetsGeometry padding;

  static bool _nonBlank(String? value) =>
      value != null && value.trim().isNotEmpty;

  void _onDeleteAccountTap(BuildContext context) {
    final handler = onDeleteAccount;
    if (handler == null) {
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        const SnackBar(
          content: Text('Account deletion is not configured for this build.'),
        ),
      );
      return;
    }

    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => DeleteAccountScreen(
          appName: config.appName,
          onConfirmDelete: handler,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accountTiles = <Widget>[];
    if (config.hasAuthentication || config.hasAccountCreation) {
      accountTiles.add(
        DeleteAccountTile(
          onTap: () => _onDeleteAccountTap(context),
        ),
      );
    }

    final legalTiles = <Widget>[];
    if (_nonBlank(config.privacyPolicyUrl)) {
      legalTiles.add(
        PrivacyPolicyTile(url: config.privacyPolicyUrl!.trim()),
      );
    }
    if (_nonBlank(config.termsUrl)) {
      legalTiles.add(TermsTile(url: config.termsUrl!.trim()));
    }
    if (_nonBlank(config.deleteAccountUrl)) {
      legalTiles.add(
        DataDeletionTile(url: config.deleteAccountUrl!.trim()),
      );
    }

    final supportTiles = <Widget>[];
    if (_nonBlank(config.supportEmail)) {
      supportTiles.add(
        ContactSupportTile(email: config.supportEmail!.trim()),
      );
    }
    supportTiles.add(const OpenSourceLicensesTile());
    supportTiles.add(const AppVersionTile());

    final developerTiles = <Widget>[];
    if (showDebugSection) {
      developerTiles.add(
        ComplianceTile(
          icon: const Icon(Icons.bug_report_outlined),
          title: 'Compliance checks (debug)',
          subtitle: 'Heuristic reminders only—not legal or store approval.',
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () {
            Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (context) => ComplianceDebugScreen(config: config),
              ),
            );
          },
        ),
      );
    }

    final sections = <Widget>[];

    void addGap() {
      if (sections.isNotEmpty) {
        sections.add(const SizedBox(height: 20));
      }
    }

    if (accountTiles.isNotEmpty) {
      sections.add(
        _ComplianceSection(
          title: 'Account',
          children: accountTiles,
        ),
      );
    }

    if (legalTiles.isNotEmpty) {
      addGap();
      sections.add(
        _ComplianceSection(
          title: 'Legal',
          children: legalTiles,
        ),
      );
    }

    addGap();
    sections.add(
      _ComplianceSection(
        title: 'Support',
        children: supportTiles,
      ),
    );

    if (developerTiles.isNotEmpty) {
      addGap();
      sections.add(
        _ComplianceSection(
          title: 'Developer',
          children: developerTiles,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: ListView(
        padding: padding,
        children: sections,
      ),
    );
  }
}

class _ComplianceSection extends StatelessWidget {
  const _ComplianceSection({
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ...children,
      ],
    );
  }
}
