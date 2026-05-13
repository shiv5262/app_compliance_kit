import 'package:flutter/material.dart';

import '../utils/email_launcher_helper.dart';
import 'compliance_tile.dart';

/// [ListTile] that opens the platform mail client via `mailto:`.
class ContactSupportTile extends StatelessWidget {
  /// Creates a tile addressed to [email].
  const ContactSupportTile({
    super.key,
    required this.email,
    this.subject,
    this.body,
    this.title = 'Contact support',
    this.subtitle,
    this.trailing = const Icon(Icons.chevron_right_rounded),
    this.textColor,
    this.iconColor,
  });

  /// Support inbox shown to end users.
  final String email;

  /// Optional prefilled subject line.
  final String? subject;

  /// Optional prefilled message body.
  final String? body;

  /// Primary label.
  final String title;

  /// Secondary line under the title.
  final String? subtitle;

  /// Shown at the end of the row.
  final Widget? trailing;

  final Color? textColor;

  final Color? iconColor;

  Future<void> _open(BuildContext context) async {
    final ok = await EmailLauncherHelper.openEmail(
      email: email,
      subject: subject,
      body: body,
    );
    if (!context.mounted || ok) return;
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      const SnackBar(content: Text('Could not open mail app.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ComplianceTile(
      icon: const Icon(Icons.support_agent_outlined),
      title: title,
      subtitle: subtitle ?? email,
      trailing: trailing,
      textColor: textColor,
      iconColor: iconColor,
      onTap: () => _open(context),
    );
  }
}
