// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:whatsapp_replica/main.dart';

void main() {
  testWidgets('shows WhatsApp tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('WhatsApp'), findsOneWidget);
    expect(find.text('Chats'), findsOneWidget);
    expect(find.text('Status'), findsOneWidget);
    expect(find.text('Calls'), findsOneWidget);
    expect(find.text('Noor'), findsOneWidget);
  });

  testWidgets('opens chat when a chat is tapped', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Noor'));
    await tester.pumpAndSettle();

    expect(find.text('online'), findsOneWidget);
    expect(find.text('Homework complete ho gaya?'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Hello');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();

    expect(find.text('Hello'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('3'), findsNothing);
  });

  testWidgets('uses each chat status and handles keyboard space', (
    WidgetTester tester,
  ) async {
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    addTearDown(tester.view.resetViewInsets);

    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Areeb'));
    await tester.pumpAndSettle();

    expect(find.text('last seen today at 6:45 p.m'), findsOneWidget);
    expect(find.text('online'), findsNothing);
  });
}
