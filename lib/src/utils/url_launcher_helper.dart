import 'package:url_launcher/url_launcher.dart';

/// Opens HTTP/HTTPS links using [url_launcher].
class UrlLauncherHelper {
  UrlLauncherHelper._();

  /// Opens [url] in the platform handler (typically the system browser).
  ///
  /// Returns whether [launchUrl] reported success. Invalid URLs return `false`.
  static Future<bool> openUrl(String url) async {
    final uri = Uri.tryParse(url.trim());
    if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
      return false;
    }
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
