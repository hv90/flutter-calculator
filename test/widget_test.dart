import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:calculator/main.dart';

// Pump the calculator on a phone-sized surface. GridView.builder only builds
// the buttons that fit the viewport, and the default 800x600 test surface is
// too short for the full keypad, so the bottom rows would never be built.
Future<void> pumpCalculator(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 2280);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const CalculatorApp());
}

void main() {
  testWidgets('adds two numbers and shows the result', (tester) async {
    await pumpCalculator(tester);

    await tester.tap(find.text('7'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('10'), findsOneWidget);
  });

  testWidgets('respects operator precedence', (tester) async {
    await pumpCalculator(tester);

    // 3 + 4 x 2 should be 11, not 14
    await tester.tap(find.text('3'));
    await tester.tap(find.text('+'));
    await tester.tap(find.text('4'));
    await tester.tap(find.text('×'));
    await tester.tap(find.text('2'));
    await tester.tap(find.text('='));
    await tester.pump();

    expect(find.text('11'), findsOneWidget);
  });

  testWidgets('C clears the expression and result', (tester) async {
    await pumpCalculator(tester);

    await tester.tap(find.text('9'));
    await tester.tap(find.text('='));
    await tester.pump();

    await tester.tap(find.text('C'));
    await tester.pump();
    expect(find.text('0'), findsWidgets);
  });
}
