import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toffeetwist/config/app_config.dart';
import 'package:toffeetwist/screens/settings_screen.dart';
import 'package:toffeetwist/services/services.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('the version shown in Settings matches pubspec.yaml', () {
    final line = File('pubspec.yaml').readAsLinesSync().firstWhere((l) => l.startsWith('version:'));
    expect(line.split(':')[1].trim().split('+').first, AppConfig.version);
  });

  testWidgets('settings show the version and a Google Play contact link', (tester) async {
    tester.view.physicalSize = const Size(360 * 2, 800 * 2);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.runAsync(() => Services.init());
    await tester.pumpWidget(const MaterialApp(home: SettingsScreen()));
    await tester.pump();
    expect(find.text('Toffee Twist ${AppConfig.version}'), findsOneWidget);
    expect(find.text('Contact us on Google Play'), findsOneWidget);
    expect(find.textContaining('[YOUR'), findsNothing);
  });
}
