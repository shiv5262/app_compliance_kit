import 'package:flutter/material.dart';

/// Shared [ListTile] styling for compliance-related settings rows.
///
/// Tuned for Material 3: rounded shape, comfortable padding, and optional
/// color overrides without fighting the ambient theme.
class ComplianceTile extends StatelessWidget {
  /// Creates a compliance row.
  const ComplianceTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.textColor,
    this.iconColor,
  });

  /// Typically an [Icon]; appears in the leading slot.
  final Widget icon;

  /// Primary label (e.g. “Privacy policy”).
  final String title;

  /// Secondary line shown under [title].
  final String? subtitle;

  /// Optional trailing widget (e.g. chevron).
  final Widget? trailing;

  /// Called when the tile is tapped.
  final VoidCallback? onTap;

  /// Overrides title/subtitle text color when non-null.
  final Color? textColor;

  /// Overrides icon color for the leading widget subtree.
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final titleStyle = theme.textTheme.titleMedium?.copyWith(
      color: textColor ?? colorScheme.onSurface,
    );
    final subtitleStyle = theme.textTheme.bodyMedium?.copyWith(
      color: textColor != null
          ? textColor!.withValues(alpha: 0.72)
          : colorScheme.onSurfaceVariant,
    );

    final leading = IconTheme.merge(
      data: IconThemeData(
        color: iconColor ?? colorScheme.primary,
        size: 24,
      ),
      child: icon,
    );

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      leading: leading,
      title: Text(title, style: titleStyle),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: subtitleStyle,
            )
          : null,
      trailing: trailing,
      onTap: onTap,
    );
  }
}
