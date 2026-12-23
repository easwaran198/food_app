import 'package:flutter_test/flutter_test.dart';
import 'package:restuarant/app.dart';

void main() {
  testWidgets('Restaurant app renders sign-in screen smoke test',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Restaurant Partner'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
  });
}
