import 'package:flutter_test/flutter_test.dart';
import 'package:classwork_3/app.dart';

void main() {
  testWidgets('Dashboard loads', (WidgetTester tester) async {
    await tester.pumpWidget(const ClassworkApp());
    expect(find.text('Dashboard'), findsOneWidget);
  });
}
