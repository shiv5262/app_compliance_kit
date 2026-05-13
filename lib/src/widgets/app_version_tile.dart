import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../utils/app_info_helper.dart';
import 'compliance_tile.dart';

/// Shows the application name and version from [package_info_plus].
class AppVersionTile extends StatelessWidget {
  /// Creates a version row; [title] defaults to “Version”.
  const AppVersionTile({
    super.key,
    this.title,
    this.icon = const Icon(Icons.info_outline_rounded),
    this.trailing,
    this.textColor,
    this.iconColor,
  });

  /// Optional override for the primary label (defaults to “Version”).
  final String? title;

  /// Leading icon for [ComplianceTile].
  final Widget icon;

  /// Optional trailing widget.
  final Widget? trailing;

  final Color? textColor;

  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return ComplianceTile(
            icon: icon,
            title: title ?? 'Version',
            subtitle: 'Could not load version',
            trailing: trailing,
            textColor: textColor,
            iconColor: iconColor,
          );
        }

        if (!snapshot.hasData) {
          return ComplianceTile(
            icon: icon,
            title: title ?? 'Version',
            subtitle: 'Loading…',
            trailing: trailing,
            textColor: textColor,
            iconColor: iconColor,
          );
        }

        final info = snapshot.data!;

        return ComplianceTile(
          icon: icon,
          title: title ?? 'Version',
          subtitle: AppInfoHelper.formatPackageInfo(info),
          trailing: trailing,
          textColor: textColor,
          iconColor: iconColor,
        );
      },
    );
  }
}
