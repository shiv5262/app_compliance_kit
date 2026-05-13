import 'package:flutter/material.dart';

import '../utils/url_launcher_helper.dart';
import 'compliance_tile.dart';

/// [ListTile] that opens a privacy policy URL in the browser.
class PrivacyPolicyTile extends StatelessWidget {
  /// Creates a tile for the given HTTPS [url].
  const PrivacyPolicyTile({
    super.key,
    required this.url,
    this.title = 'Privacy policy',
    this.subtitle,
    this.trailing = const Icon(Icons.chevron_right_rounded),
    this.textColor,
    this.iconColor,
  });

  /// Public document URL (typically `https://…`).
  final String url;

  /// Primary label.
  final String title;

  /// Secondary line under the title.
  final String? subtitle;

  /// Shown at the end of the row; defaults to a chevron.
  final Widget? trailing;

  /// Overrides default text colors for title/subtitle.
  final Color? textColor;

  /// Overrides the leading icon color.
  final Color? iconColor;

  Future<void> _open(BuildContext context) async {
    final ok = await UrlLauncherHelper.openUrl(url);
    if (!context.mounted || ok) return;
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      const SnackBar(content: Text('Could not open privacy policy link.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ComplianceTile(
      icon: const Icon(Icons.privacy_tip_outlined),
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      textColor: textColor,
      iconColor: iconColor,
      onTap: () => _open(context),
    );
  }
}
