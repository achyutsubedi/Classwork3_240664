import 'package:material_ui/material_ui.dart';

/// Reusable layout for calculator pages:
/// AppBar + scrollable input fields + optional result card.
class CalculatorScaffold extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final String result;

  const CalculatorScaffold({
    super.key,
    required this.title,
    required this.children,
    this.result = '',
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: scheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...children,
            if (result.isNotEmpty) ...[
              const SizedBox(height: 24),
              Card(
                color: scheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    result,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
