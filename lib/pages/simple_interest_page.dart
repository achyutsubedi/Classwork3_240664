import 'package:material_ui/material_ui.dart';

import '../widgets/calculator_scaffold.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _pController = TextEditingController();
  final _rController = TextEditingController();
  final _tController = TextEditingController();
  String _result = '';

  void _calculate() {
    final p = double.tryParse(_pController.text.trim());
    final r = double.tryParse(_rController.text.trim());
    final t = double.tryParse(_tController.text.trim());
    if (p == null || r == null || t == null) {
      setState(() => _result = 'Please fill all fields with valid numbers');
      return;
    }
    final si = (p * r * t) / 100;
    setState(
      () => _result =
          'Simple Interest = ${si.toStringAsFixed(2)}\n'
          'Total Amount = ${(p + si).toStringAsFixed(2)}',
    );
  }

  @override
  void dispose() {
    _pController.dispose();
    _rController.dispose();
    _tController.dispose();
    super.dispose();
  }

  Widget _field(TextEditingController c, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: c,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorScaffold(
      title: 'Simple Interest',
      result: _result,
      children: [
        _field(_pController, 'Principal'),
        _field(_rController, 'Rate (% per year)'),
        _field(_tController, 'Time (years)'),
        ElevatedButton(onPressed: _calculate, child: const Text('Calculate')),
      ],
    );
  }
}
