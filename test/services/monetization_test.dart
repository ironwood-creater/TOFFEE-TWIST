import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toffeetwist/config/ads_config.dart';
import 'package:toffeetwist/config/iap_config.dart';
import 'package:toffeetwist/services/iap_service.dart';
import 'package:toffeetwist/services/progress_service.dart';

void main() {
  test('the mid-level video: from level 5, after half the moves, once', () {
    bool offer({int level = 5, int used = 10, bool already = false, bool ready = true}) =>
        MidLevelVideoPolicy.shouldOffer(
            level: level, levelMoves: 20, movesUsed: used, alreadyUsed: already, videoReady: ready);
    expect(offer(), isTrue);
    expect(offer(level: 4), isFalse);
    expect(offer(used: 9), isFalse);
    expect(offer(already: true), isFalse);
    expect(offer(ready: false), isFalse);
  });

  group('interstitial rules', () {
    bool show(int level, int since, {bool removeAds = false}) =>
        InterstitialPolicy.shouldShow(levelJustPlayed: level, levelsSinceLast: since, removeAds: removeAds);

    test('never before level 10', () {
      for (var level = 1; level < 10; level++) {
        expect(show(level, 99), isFalse, reason: 'level $level');
      }
      expect(show(10, 3), isTrue);
    });

    test('at most once every 3 levels', () {
      expect(show(15, 0), isFalse);
      expect(show(15, 2), isFalse);
      expect(show(15, 3), isTrue);
    });

    test('never after buying Remove Ads', () {
      expect(show(50, 10, removeAds: true), isFalse);
    });

    test('simulated play: one interstitial per 3 finished levels after level 10', () async {
      SharedPreferences.setMockInitialValues({});
      final p = ProgressService(await SharedPreferences.getInstance());
      final shownAfter = <int>[];
      for (var level = 1; level <= 30; level++) {
        p.recordWin(level, 1, 100);
        if (show(level, p.levelsSinceInterstitial)) {
          p.interstitialShown();
          shownAfter.add(level);
        }
      }
      expect(shownAfter.first, 10);
      for (var i = 1; i < shownAfter.length; i++) {
        expect(shownAfter[i] - shownAfter[i - 1], greaterThanOrEqualTo(3));
      }
    });
  });

  group('ad and product config', () {
    test('test ad IDs are Google\'s official test IDs', () {
      expect(AdsConfig.testAppId, startsWith('ca-app-pub-3940256099942544~'));
      for (final id in [AdsConfig.testBannerId, AdsConfig.testInterstitialId, AdsConfig.testRewardedId]) {
        expect(id, startsWith('ca-app-pub-3940256099942544/'));
      }
    });

    test('real ad IDs are complete and come from one AdMob account', () {
      final pub = RegExp(r'^ca-app-pub-(\d{16})~\d{10}$').firstMatch(AdsConfig.realAppId)?.group(1);
      expect(pub, isNotNull, reason: 'realAppId must look like ca-app-pub-<16 digits>~<10 digits>');
      for (final id in [AdsConfig.realBannerId, AdsConfig.realInterstitialId, AdsConfig.realRewardedId]) {
        expect(id, matches(RegExp('^ca-app-pub-$pub/\\d{10}\$')));
      }
      expect({AdsConfig.realBannerId, AdsConfig.realInterstitialId, AdsConfig.realRewardedId}, hasLength(3));
      // AdMob checks that the website lists the same publisher ID.
      final appAds = File('website/app-ads.txt').readAsStringSync();
      expect(appAds, contains('google.com, pub-$pub, DIRECT, f08c47fec0942fa0'));
    });

    test('the Android build reads the same ad settings as the game', () {
      // android/app/build.gradle.kts copies the app ID into AndroidManifest.xml
      // using these exact patterns. A wrong app ID stops real ads.
      final src = File('lib/config/ads_config.dart').readAsStringSync();
      final testAds = RegExp(r'static const bool useTestAds\s*=\s*(true|false)').firstMatch(src)?.group(1);
      expect(testAds, '${AdsConfig.useTestAds}');
      String dartString(String name) =>
          RegExp('static const String $name' r"\s*=\s*'([^']*)'").firstMatch(src)!.group(1)!;
      expect(dartString('realAppId'), AdsConfig.realAppId);
      expect(dartString('testAppId'), AdsConfig.testAppId);
      final gradle = File('android/app/build.gradle.kts').readAsStringSync();
      expect(gradle, contains('static const bool useTestAds'));
      expect(gradle, contains('static const String '));
    });

    test('debug builds (and tests) always use test ads', () {
      expect(AdsConfig.usingTestAds, isTrue);
      expect(AdsConfig.bannerId, AdsConfig.testBannerId);
      expect(AdsConfig.interstitialId, AdsConfig.testInterstitialId);
      expect(AdsConfig.rewardedId, AdsConfig.testRewardedId);
    });

    test('shop shows 3 coin packs and Remove Ads', () {
      final products = placeholderProducts();
      expect(products.where((p) => p.coins > 0), hasLength(3));
      expect(products.where((p) => p.removeAds), hasLength(1));
      expect(IapConfig.allIds, hasLength(4));
    });

    test('a coin purchase is delivered only once', () async {
      SharedPreferences.setMockInitialValues({});
      final p = ProgressService(await SharedPreferences.getInstance());
      expect(p.markPurchaseDelivered('GPA.1234'), isTrue);
      expect(p.markPurchaseDelivered('GPA.1234'), isFalse);
      await p.reset();
      expect(p.markPurchaseDelivered('GPA.1234'), isFalse, reason: 'reset keeps purchase history');
    });
  });
}
