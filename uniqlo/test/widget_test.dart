import 'package:flutter_test/flutter_test.dart';
import 'package:uniqlo/main.dart';

void main() {
  testWidgets('Uniqlo list view test', (WidgetTester tester) async {
    await tester.pumpWidget(const UniqloApp());

    expect(find.text('Uniqlo'), findsOneWidget);
    expect(find.text('AIRism Cotton Oversized T-Shirt'), findsOneWidget);
  });
}
