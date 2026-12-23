import 'package:chinnaas_deliveryboy/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Delivery app renders sign-in screen smoke test',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Food Delivery Partner'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
  });
}
