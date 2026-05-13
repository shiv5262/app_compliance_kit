import 'package:flutter/material.dart';

import 'compliance_tile.dart';

/// Opens Flutter’s bundled [LicensePage] for dependency notices.
class OpenSourceLicensesTile extends StatelessWidget {
  /// Creates a tile that presents [showLicensePage] when tapped.
  const OpenSourceLicensesTile({
    super.key,
    this.title = 'Open source licenses',
    this.subtitle,
    this.trailing = const Icon(Icons.chevron_right_rounded),
    this.textColor,
    this.iconColor,
  });

  /// Primary label.
  final String title;

  /// Secondary line under the title.
  final String? subtitle;

  /// Shown at the end of the row.
  final Widget? trailing;

  final Color? textColor;

  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return ComplianceTile(
      icon: const Icon(Icons.integration_instructions_outlined),
      title: title,
      subtitle: subtitle,
      trailing: trailing,
      textColor: textColor,
      iconColor: iconColor,
      onTap: () => showLicensePage(context: context),
    );
  }
}
