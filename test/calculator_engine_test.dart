import 'package:flutter_test/flutter_test.dart';

import 'package:calculator/calculator_engine.dart';

// Unit tests for the pure engine: the fast TDD layer. Each test maps directly
// to a scenario in features/calculator.feature, so the behaviour we specified
// up front is exactly what gets verified.
void main() {
  group('CalculatorEngine.evaluate', () {
    test('Adding two numbers: 7 + 3 = 10', () {
      expect(CalculatorEngine.evaluate('7+3'), '10');
    });

    test('Operator precedence is respected: 3 + 4 × 2 = 11', () {
      expect(CalculatorEngine.evaluate('3+4×2'), '11');
    });

    test('Dividing produces a decimal: 9 ÷ 2 = 4.5', () {
      expect(CalculatorEngine.evaluate('9÷2'), '4.5');
    });

    test('An invalid expression shows an error: "7 +" -> Error', () {
      expect(CalculatorEngine.evaluate('7+'), 'Error');
    });

    test('An empty expression is 0', () {
      expect(CalculatorEngine.evaluate(''), '0');
    });
  });
}
