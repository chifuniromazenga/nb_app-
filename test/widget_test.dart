import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:nb_app/main.dart';

void main() {
  testWidgets('dashboard fits on a narrow phone screen', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());

    expect(tester.takeException(), isNull);
  });

  testWidgets('dashboard shows the account summary and navigates to tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Good morning,'), findsOneWidget);
    expect(find.text('Ivanah Mazenga'), findsOneWidget);
    expect(find.text('K 24,580.50'), findsOneWidget);
    expect(find.text('Recent transactions'), findsOneWidget);
    expect(find.text('Saving for your goals'), findsOneWidget);

    await tester.tap(find.text('Transfer').last);
    await tester.pumpAndSettle();
    expect(find.text('Send money securely'), findsOneWidget);

    await tester.tap(find.text('Cards').last);
    await tester.pumpAndSettle();
    expect(find.text('Manage your cards'), findsOneWidget);

    await tester.tap(find.text('Transactions').last);
    await tester.pumpAndSettle();
    expect(find.text('Your recent account activity'), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Your account and preferences'), findsOneWidget);
  });
}
