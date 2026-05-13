import 'package:package_info_plus/package_info_plus.dart';

/// Reads package metadata via [package_info_plus].
class AppInfoHelper {
  AppInfoHelper._();

  /// Returns a single-line summary such as `My App 1.2.3 (42)`.
  static Future<String> getAppVersionText() async {
    final info = await PackageInfo.fromPlatform();
    return formatPackageInfo(info);
  }

  /// Formats [info] the same way as [getAppVersionText].
  static String formatPackageInfo(PackageInfo info) =>
      '${info.appName} ${info.version} (${info.buildNumber})';
}
