import 'package:math_expressions/math_expressions.dart';

/// Pure calculation logic, with no Flutter dependency, so it can be unit-tested
/// directly against the scenarios in `features/calculator.feature`. Keeping the
/// math out of the widget is what makes the TDD layer
/// (`test/calculator_engine_test.dart`) fast and focused.
class CalculatorEngine {
  /// Evaluates a display expression that may use the on-screen operators
  /// `×`, `÷` and `%`, and returns the formatted result. Returns `'0'` for an
  /// empty expression and `'Error'` for anything that cannot be evaluated.
  static String evaluate(String expression) {
    if (expression.trim().isEmpty) return '0';
    try {
      final normalized = expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/')
          .replaceAll('%', '/100');
      final ExpressionParser parser = GrammarParser();
      final Expression exp = parser.parse(normalized);
      final evaluator = RealEvaluator(ContextModel());
      final double number = evaluator.evaluate(exp).toDouble();
      if (number.isNaN || number.isInfinite) return 'Error';
      return number == number.roundToDouble()
          ? number.toInt().toString()
          : number.toString();
    } catch (_) {
      return 'Error';
    }
  }
}
