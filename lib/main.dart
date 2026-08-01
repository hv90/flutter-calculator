import 'package:flutter/material.dart';

import 'calculator_engine.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C5CE7),
          brightness: Brightness.dark,
        ),
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '0';

  // The keypad, row by row (5 rows x 4 keys).
  static const List<List<String>> _rows = [
    ['C', '⌫', '%', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '-'],
    ['1', '2', '3', '+'],
    ['±', '0', '.', '='],
  ];

  void _onTap(String key) {
    setState(() {
      switch (key) {
        case 'C':
          _expression = '';
          _result = '0';
          break;
        case '⌫':
          if (_expression.isNotEmpty) {
            _expression = _expression.substring(0, _expression.length - 1);
          }
          break;
        case '±':
          if (_expression.startsWith('-')) {
            _expression = _expression.substring(1);
          } else if (_expression.isNotEmpty) {
            _expression = '-$_expression';
          }
          break;
        case '=':
          _result = CalculatorEngine.evaluate(_expression);
          break;
        default:
          _expression += key;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            // Cap the width on wide screens; fill the height within vertical
            // margins so the whole calculator always fits, never overflows.
            constraints: const BoxConstraints(maxWidth: 480),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 24, 12, 24),
              child: Column(
                children: [
                  // Display: expression above, result below, bottom-right.
                  Expanded(
                    flex: 2,
                    child: Container(
                      width: double.infinity,
                      alignment: Alignment.bottomRight,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.bottomRight,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              _expression.isEmpty ? '0' : _expression,
                              style: TextStyle(
                                fontSize: 32,
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _result,
                              style: TextStyle(
                                fontSize: 56,
                                fontWeight: FontWeight.w600,
                                color: scheme.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Keypad: 5 rows that split the remaining height evenly, each
                  // with 4 keys that split the width evenly. No fixed sizes, so
                  // the buttons scale to whatever space is available.
                  Expanded(
                    flex: 5,
                    child: Column(
                      children: [
                        for (final row in _rows)
                          Expanded(
                            child: Row(
                              children: [
                                for (final key in row)
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: _KeypadButton(
                                        label: key,
                                        onTap: () => _onTap(key),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _KeypadButton extends StatelessWidget {
  const _KeypadButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isOperator = '÷×-+=%'.contains(label);
    final isAction = label == 'C' || label == '⌫' || label == '±';
    final Color background = label == '='
        ? scheme.primary
        : isOperator
        ? scheme.primaryContainer
        : isAction
        ? scheme.surfaceContainerHighest
        : scheme.surfaceContainerHigh;
    final Color foreground = label == '='
        ? scheme.onPrimary
        : isOperator
        ? scheme.onPrimaryContainer
        : scheme.onSurface;
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  color: foreground,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
