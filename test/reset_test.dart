import 'package:daily_armourup/core/router/app_router.dart';
import 'package:daily_armourup/core/storage/local_storage_service.dart';
import 'package:daily_armourup/features/onboarding/providers/onboarding_provider.dart';
import 'package:daily_armourup/main.dart';
import 'package:daily_armourup/shared/providers/app_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _settle(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  testWidgets('Reset all app data also clears in-progress onboarding answers',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 6000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      LocalStorageService.keyUserProfile:
          '{"name":"Sam","onboardingCompleted":true}',
    });
    PackageInfo.setMockInitialValues(
      appName: 'Armour Up Daily',
      packageName: 'com.hustlebluprint.armourupdaily',
      version: '1.0.0',
      buildNumber: '2',
      buildSignature: '',
    );
    final storage = await LocalStorageService.init();
    await tester.pumpWidget(ProviderScope(
      overrides: [localStorageProvider.overrideWithValue(storage)],
      child: const ArmourAndPrayerApp(),
    ));
    await _settle(tester);
    final container =
        ProviderScope.containerOf(tester.element(find.byType(MaterialApp)));

    // Answers held in memory from onboarding earlier in this session.
    container.read(onboardingProvider.notifier)
      ..setName('Sam')
      ..toggleFocusArea('Purity');

    container.read(appRouterProvider).go(AppRoutes.profile);
    await _settle(tester);
    await tester.ensureVisible(find.text('Reset all app data'));
    await tester.tap(find.text('Reset all app data'));
    await _settle(tester);
    await tester.tap(find.text('Delete everything'));
    await _settle(tester);

    final draft = container.read(onboardingProvider);
    expect(draft.name, isEmpty);
    expect(draft.focusAreas, isEmpty);
    expect(storage.readJson(LocalStorageService.keyUserProfile), isNull);
  });
}
