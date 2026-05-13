import 'package:flutter/material.dart';

import 'compliance_tile.dart';

/// Settings row that navigates to account deletion or related flows.
///
/// Uses the theme’s error ([ColorScheme.error]) palette for a clear destructive
/// affordance without overriding the entire app theme.
class DeleteAccountTile extends StatelessWidget {
  /// Creates a tile with danger styling and a required [onTap].
  const DeleteAccountTile({
    super.key,
    this.title = 'Delete Account',
    this.subtitle = 'Request or permanently delete your account',
    this.trailing = const Icon(Icons.chevron_right_rounded),
    required this.onTap,
  });

  /// Primary label.
  final String title;

  /// Secondary line under [title].
  final String subtitle;

  /// Shown at the end of the row.
  final Widget trailing;

  /// Called when the user chooses this action (e.g. push [DeleteAccountScreen]).
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final danger = colorScheme.error;

    return ComplianceTile(
      icon: const Icon(Icons.delete_forever_outlined),
      title: title,
      subtitle: subtitle,
      trailing: IconTheme.merge(
        data: IconThemeData(color: danger),
        child: trailing,
      ),
      textColor: danger,
      iconColor: danger,
      onTap: onTap,
    );
  }
}
