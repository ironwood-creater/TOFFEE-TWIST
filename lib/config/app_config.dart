/// General app settings you may want to change before publishing.
abstract final class AppConfig {
  static const appName = 'Toffee Twist';
  static const storeTitle = 'Toffee Twist: Sweet Match 3';

  /// The privacy policy on the game's website (website/privacy.html, hosted
  /// on Vercel). Use the same address in Google Play Console.
  static const privacyPolicyUrl = 'https://toffee-twist.vercel.app/privacy';

  /// The game's Google Play page. Settings links here as the way to contact
  /// us: the page shows the support e-mail set in Play Console.
  static const storeUrl = 'https://play.google.com/store/apps/details?id=com.toffeetwist';

  /// Shown in Settings. Must match "version:" in pubspec.yaml (a test checks
  /// this).
  static const version = '1.0.6';
}
