import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uniqlo/Model/uniqlo.dart';
import 'package:uniqlo/main.dart';

void main() {
  test('Uniqlo model has 20 items and 9 categories', () {
    expect(Uniqlo.samples.length, 20);
    expect(UniqloCategory.categories.length, 9);
  });

  testWidgets('Uniqlo home screen matches reference layout and shows 20 items', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const UniqloApp());
    await tester.pumpAndSettle();

    // Hero banner elements
    expect(find.text('BRATOP'), findsOneWidget);
    expect(find.text('Bra Top'), findsOneWidget);
    expect(find.text('ผู้หญิง'), findsOneWidget);
    expect(find.text('ผู้ชาย'), findsOneWidget);
    expect(find.text('เด็ก'), findsOneWidget);
    expect(find.text('เด็กอ่อน'), findsOneWidget);

    // Verify category grid was removed
    expect(find.text('หมวดหมู่สินค้า'), findsNothing);

    // Bottom nav bar elements
    expect(find.text('หน้าแรก'), findsOneWidget);
    expect(find.text('รายการโปรด'), findsOneWidget);
    expect(find.text('การแจ้งเตือน'), findsOneWidget);
    expect(find.text('สมาชิก'), findsOneWidget);
    expect(find.text('เมนู'), findsOneWidget);

    // Scroll down to verify 20-item product list header & items render
    await tester.scrollUntilVisible(
      find.text('สินค้าทั้งหมด 20 รายการ'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('สินค้าทั้งหมด 20 รายการ'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('AIRism Cotton Oversized T-Shirt'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('AIRism Cotton Oversized T-Shirt'), findsOneWidget);
  });
}
