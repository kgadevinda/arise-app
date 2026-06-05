import 'package:flutter_test/flutter_test.dart';

import 'package:mobile_design/main.dart';

void main() {
  testWidgets('opens path screen after profile', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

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
