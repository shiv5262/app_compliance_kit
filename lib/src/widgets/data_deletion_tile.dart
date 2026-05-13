import 'package:flutter/material.dart';

import '../utils/url_launcher_helper.dart';
import 'compliance_tile.dart';

/// [ListTile] that opens account or data-deletion instructions in the browser.
class DataDeletionTile extends StatelessWidget {
  /// Creates a tile for the given [url].
  const DataDeletionTile({
    super.key,
    required this.url,
    this.title = 'Delete account & data',
    this.subtitle,
    this.trailing = const Icon(Icons.chevron_right_rounded),
    this.textColor,
    this.iconColor,
  });

  /// Help-center or web flow URL (typically `https://…`).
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
      const SnackBar(content: Text('Could not open account deletion link.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ComplianceTile(
      icon: const Icon(Icons.delete_outline_rounded),
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      textColor: textColor,
      iconColor: iconColor,
      onTap: () => _open(context),
    );
  }
}
