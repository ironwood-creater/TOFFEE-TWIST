import 'package:flutter/foundation.dart' show kReleaseMode;

/// ALL AdMob settings live in this one file.
///
/// The real IDs below come from the AdMob account that owns Toffee Twist
/// (https://apps.admob.com). The store (release) build shows real ads.
/// Debug builds (`flutter run`) always show Google's official test ads, so you
/// never see - or accidentally tap - your own real ads while developing.
/// Set `useTestAds = true` to use test ads in release builds too.
///
/// The Android build reads the app ID from this file too (see
/// android/app/build.gradle.kts), so you never edit AndroidManifest.xml.
/// `website/app-ads.txt` must list the same publisher ID (pub-...).
abstract final class AdsConfig {
  static const bool useTestAds = false;

  // --- Your real IDs ---------------------------------------------------------
  static const String realAppId = 'ca-app-pub-3947309447260103~4806712225';
  static const String realBannerId = 'ca-app-pub-3947309447260103/3255112355';
  static const String realInterstitialId = 'ca-app-pub-3947309447260103/7767917480';
  static const String realRewardedId = 'ca-app-pub-3947309447260103/1205991527';

  // --- Google's official test IDs (do not change) ---------------------------
  static const String testAppId = 'ca-app-pub-3940256099942544~3347511713';
  static const String testBannerId = 'ca-app-pub-3940256099942544/9214589741';
  static const String testInterstitialId = 'ca-app-pub-3940256099942544/1033173712';
  static const String testRewardedId = 'ca-app-pub-3940256099942544/5224354917';

  /// Test ad units in debug builds; they work with any app ID.
  static bool get usingTestAds => useTestAds || !kReleaseMode;

  static String get bannerId => usingTestAds ? testBannerId : realBannerId;
  static String get interstitialId => usingTestAds ? testInterstitialId : realInterstitialId;
  static String get rewardedId => usingTestAds ? testRewardedId : realRewardedId;

  // --- Ad rules --------------------------------------------------------------
  /// No interstitial ads before this level is finished.
  static const int firstInterstitialLevel = 10;

  /// At most one interstitial every this many finished levels.
  static const int levelsBetweenInterstitials = 3;

  /// From this level on, an optional "+5 moves" video is offered halfway
  /// through a level.
  ///
  /// Keep it optional: Google Play and AdMob do not allow full-screen ads that
  /// interrupt a level. Only videos the player chooses to watch are allowed
  /// during play.
  static const int firstMidLevelVideo = 5;
}

/// When the optional "+5 moves" video button is shown during a level.
abstract final class MidLevelVideoPolicy {
  static const int moves = 5;

  /// Once per level, after half of the level's moves are used.
  static bool shouldOffer({
    required int level,
    required int levelMoves,
    required int movesUsed,
    required bool alreadyUsed,
    required bool videoReady,
  }) =>
      videoReady && !alreadyUsed && level >= AdsConfig.firstMidLevelVideo && movesUsed * 2 >= levelMoves;
}

/// When an interstitial may be shown (only ever called between levels).
abstract final class InterstitialPolicy {
  static bool shouldShow({
    required int levelJustPlayed,
    required int levelsSinceLast,
    required bool removeAds,
  }) =>
      !removeAds &&
      levelJustPlayed >= AdsConfig.firstInterstitialLevel &&
      levelsSinceLast >= AdsConfig.levelsBetweenInterstitials;
}
