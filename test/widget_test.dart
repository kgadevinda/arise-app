import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mobile_design/core/services/local_storage.dart';
import 'package:mobile_design/features/challenge/providers/challenge_provider.dart';
import 'package:mobile_design/main.dart';

void main() {
  testWidgets('opens path screen after profile', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({});
    final localStorage = LocalStorage();
    await localStorage.init();
    final challengeProvider = ChallengeProvider(localStorage: localStorage);
    await challengeProvider.loadProfile();

    await tester.pumpWidget(MyApp(challengeProvider: challengeProvider));

    expect(find.text('SYSTEM NOTIFICATION'), findsOneWidget);
    expect(find.text('START AWAKENING'), findsOneWidget);

    await tester.tap(find.text('START AWAKENING'));
    await tester.pumpAndSettle();

    expect(find.text('CREATE PROFILE'), findsOneWidget);
    expect(find.text('Register your identity with the System'), findsOneWidget);
    expect(find.text('CONTINUE'), findsOneWidget);

    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();

    expect(find.text('SELECT YOUR\nPATH'), findsOneWidget);
    expect(find.text('FIGHTER'), findsOneWidget);
    expect(find.text('ASSASSIN'), findsOneWidget);
  });
}
