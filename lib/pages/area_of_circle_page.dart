import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../widgets/calculator_scaffold.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final _radiusController = TextEditingController();
  String _result = '';

  void _calculate() {
    final r = double.tryParse(_radiusController.text.trim());
    if (r == null || r < 0) {
      setState(() => _result = 'Please enter a valid radius');
      return;
    }
    final area = pi * r * r;
    setState(() => _result = 'Area = ${area.toStringAsFixed(2)}');
  }

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorScaffold(
      title: 'Area of Circle',
      result: _result,
      children: [
        TextField(
          controller: _radiusController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Radius',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(onPressed: _calculate, child: const Text('Calculate')),
      ],
    );
  }
}
