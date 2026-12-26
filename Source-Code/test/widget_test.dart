import 'package:flutter_test/flutter_test.dart';
import 'package:urbania/main.dart';

void main() {
  testWidgets('UrbaniaApp renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const UrbaniaApp());
    expect(find.text('Urbania'), findsWidgets);
    expect(find.text('Your Municipality Guide'), findsOneWidget);
  });
}
