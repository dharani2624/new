import 'package:flutter_test/flutter_test.dart';
import 'package:urbania/main.dart';

void main() {
  testWidgets('UrbaniaApp displays splash screen branding',
      (WidgetTester tester) async {
    await tester.pumpWidget(const UrbaniaApp());
    expect(find.text('Urbania'), findsOneWidget);
    expect(find.text('Your Municipality Guide'), findsOneWidget);
  });
}
