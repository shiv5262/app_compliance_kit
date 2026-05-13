import 'package:url_launcher/url_launcher.dart';

/// Builds `mailto:` URIs and opens the user’s mail client when possible.
class EmailLauncherHelper {
  EmailLauncherHelper._();

  /// Opens the default mail app addressed to [email].
  ///
  /// Optional [subject] and [body] are included when supported by the platform.
  /// Returns whether [launchUrl] reported success.
  static Future<bool> openEmail({
    required String email,
    String? subject,
    String? body,
  }) async {
    final trimmed = email.trim();
    if (trimmed.isEmpty) return false;

    final query = <String, String>{
      if (subject != null && subject.isNotEmpty) 'subject': subject,
      if (body != null && body.isNotEmpty) 'body': body,
    };

    final uri = Uri(
      scheme: 'mailto',
      path: trimmed,
      queryParameters: query.isEmpty ? null : query,
    );

    return launchUrl(uri);
  }
}
