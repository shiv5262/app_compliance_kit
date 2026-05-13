/// Describes app capabilities and policies used by [ComplianceChecker].
///
/// This is a configuration snapshot only; it does not validate URLs or
/// guarantee alignment with store guidelines.
class ComplianceConfig {
  /// Creates a compliance configuration for the given [appName].
  ///
  /// All boolean fields default to [false] unless set explicitly.
  const ComplianceConfig({
    required this.appName,
    this.hasAuthentication = false,
    this.hasAccountCreation = false,
    this.collectsPersonalData = false,
    this.usesLocation = false,
    this.usesCamera = false,
    this.usesMicrophone = false,
    this.usesNotifications = false,
    this.targetsChildren = false,
    this.privacyPolicyUrl,
    this.termsUrl,
    this.deleteAccountUrl,
    this.supportEmail,
    this.hasDeleteAccountInApp = false,
    this.showsAppVersion = false,
    this.hasContactSupport = false,
    this.hasDataDeletionRequest = false,
  });

  /// Display name of the app (used in reports and summaries).
  final String appName;

  /// Whether the app offers sign-in or authenticated sessions.
  final bool hasAuthentication;

  /// Whether users can create an account in the app.
  final bool hasAccountCreation;

  /// Whether the app collects personal or sensitive user data.
  final bool collectsPersonalData;

  /// Whether the app uses device location.
  final bool usesLocation;

  /// Whether the app uses the camera.
  final bool usesCamera;

  /// Whether the app uses the microphone.
  final bool usesMicrophone;

  /// Whether the app uses push or local notifications.
  final bool usesNotifications;

  /// Whether the app is directed at children (or mixed audience).
  final bool targetsChildren;

  /// Public HTTPS URL for the privacy policy, if applicable.
  final String? privacyPolicyUrl;

  /// Public HTTPS URL for terms of use / EULA, if applicable.
  final String? termsUrl;

  /// URL where users can request account or data deletion, if applicable.
  final String? deleteAccountUrl;

  /// Support contact email shown to users, if applicable.
  final String? supportEmail;

  /// Whether account deletion is available inside the app.
  final bool hasDeleteAccountInApp;

  /// Whether the app surfaces its version/build to users (e.g. in settings).
  final bool showsAppVersion;

  /// Whether users can reach support from the app (form, chat, email UI).
  final bool hasContactSupport;

  /// Whether the app offers a way to request deletion of user data.
  final bool hasDataDeletionRequest;
}
