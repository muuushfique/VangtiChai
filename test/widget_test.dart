// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:vangtichai/main.dart';

void main() {
  group('VangtiChai App Tests', () {
    testWidgets('App launches and displays correctly',
        (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(VangtiChaiApp());

      // Verify that the app title is displayed
      expect(find.text('VangtiChai - Change Calculator'), findsOneWidget);

      // Verify initial amount display
      expect(find.text('Taka: 0'), findsOneWidget);

      // Verify that number buttons are present
      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('4'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);
      expect(find.text('6'), findsOneWidget);
      expect(find.text('7'), findsOneWidget);
      expect(find.text('8'), findsOneWidget);
      expect(find.text('9'), findsOneWidget);
      expect(find.text('0'), findsOneWidget);

      // Verify clear button is present
      expect(find.text('C'), findsOneWidget);

      // Verify table headers are present
      expect(find.text('Note'), findsOneWidget);
      expect(find.text('Count'), findsOneWidget);
    });

    testWidgets('Number input works correctly', (WidgetTester tester) async {
      await tester.pumpWidget(VangtiChaiApp());

      // Tap on number 1
      await tester.tap(find.text('1'));
      await tester.pump();

      // Verify the display shows 1
      expect(find.text('Taka: 1'), findsOneWidget);

      // Tap on number 2
      await tester.tap(find.text('2'));
      await tester.pump();

      // Verify the display shows 12
      expect(find.text('Taka: 12'), findsOneWidget);

      // Tap on number 3
      await tester.tap(find.text('3'));
      await tester.pump();

      // Verify the display shows 123
      expect(find.text('Taka: 123'), findsOneWidget);
    });

    testWidgets('Clear button works correctly', (WidgetTester tester) async {
      await tester.pumpWidget(VangtiChaiApp());

      // Enter some numbers
      await tester.tap(find.text('5'));
      await tester.pump();
      await tester.tap(find.text('0'));
      await tester.pump();
      await tester.tap(find.text('0'));
      await tester.pump();

      // Verify display shows 500
      expect(find.text('Taka: 500'), findsOneWidget);

      // Tap clear button
      await tester.tap(find.text('C'));
      await tester.pump();

      // Verify display is reset to 0
      expect(find.text('Taka: 0'), findsOneWidget);
    });

    testWidgets('Change calculation works for simple amount',
        (WidgetTester tester) async {
      await tester.pumpWidget(VangtiChaiApp());

      // Enter 50
      await tester.tap(find.text('5'));
      await tester.pump();
      await tester.tap(find.text('0'));
      await tester.pump();

      // Verify the display shows 50
      expect(find.text('Taka: 50'), findsOneWidget);

      // The change calculation should automatically update
      // We can verify the app doesn't crash and displays properly
      expect(find.text('Note'), findsOneWidget);
      expect(find.text('Count'), findsOneWidget);
    });
  });
}
