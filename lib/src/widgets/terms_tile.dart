import 'package:flutter/material.dart';

import '../utils/url_launcher_helper.dart';
import 'compliance_tile.dart';

/// [ListTile] that opens terms / EULA content in the browser.
class TermsTile extends StatelessWidget {
  /// Creates a tile for the given [url].
  const TermsTile({
    super.key,
    required this.url,
    this.title = 'Terms of service',
    this.subtitle,
    this.trailing = const Icon(Icons.chevron_right_rounded),
    this.textColor,
    this.iconColor,
  });

  /// Public terms URL.
  final String url;

  /// Primary label.
  final String title;

  /// Secondary line under the title.
  final String? subtitle;

  /// Shown at the end of the row.
  final Widget? trailing;

  final Color? textColor;

  final Color? iconColor;

  Future<void> _open(BuildContext context) async {
    final ok = await UrlLauncherHelper.openUrl(url);
    if (!context.mounted || ok) return;
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      const SnackBar(content: Text('Could not open terms link.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ComplianceTile(
      icon: const Icon(Icons.article_outlined),
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      textColor: textColor,
      iconColor: iconColor,
      onTap: () => _open(context),
    );
  }
}
