import 'package:material_ui/material_ui.dart';

import '../widgets/calculator_scaffold.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _aController = TextEditingController();
  final _bController = TextEditingController();
  String _result = '';

  void _operate(String op) {
    final a = double.tryParse(_aController.text.trim());
    final b = double.tryParse(_bController.text.trim());
    if (a == null || b == null) {
      setState(() => _result = 'Please enter two valid numbers');
      return;
    }
    double value;
    switch (op) {
      case '+':
        value = a + b;
        break;
      case '-':
        value = a - b;
        break;
      case '×':
        value = a * b;
        break;
      case '÷':
        if (b == 0) {
          setState(() => _result = 'Cannot divide by zero');
          return;
        }
        value = a / b;
        break;
      default:
        return;
    }
    setState(() => _result = 'Result = ${value.toStringAsFixed(2)}');
  }

  @override
  void dispose() {
    _aController.dispose();
    _bController.dispose();
    super.dispose();
  }

  Widget _opButton(String op) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          onPressed: () => _operate(op),
          child: Text(op, style: const TextStyle(fontSize: 20)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const numType = TextInputType.numberWithOptions(
      decimal: true,
      signed: true,
    );
    return CalculatorScaffold(
      title: 'Arithmetic Operations',
      result: _result,
      children: [
        TextField(
          controller: _aController,
          keyboardType: numType,
          decoration: const InputDecoration(
            labelText: 'First number',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _bController,
          keyboardType: numType,
          decoration: const InputDecoration(
            labelText: 'Second number',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _opButton('+'),
            _opButton('-'),
            _opButton('×'),
            _opButton('÷'),
          ],
        ),
      ],
    );
  }
}
