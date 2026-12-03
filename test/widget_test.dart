import 'dart:ui';

import 'package:fashion_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Mobile onboarding, catalog, details, and bag flow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const RunovaApp());

    expect(find.text('Get Started'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Tailored Trends,'), findsOneWidget);
    final productFinder = find.text('Oxford Stripe Poplin').last;
    expect(productFinder, findsOneWidget);
    await tester.ensureVisible(productFinder);
    await tester.pumpAndSettle();
    await tester.tap(productFinder);
    await tester.pumpAndSettle();

    expect(find.text('Product Details'), findsOneWidget);
    expect(find.text('Add to Cart'), findsOneWidget);
    await tester.tap(find.text('Add to Cart'));
    await tester.pumpAndSettle();
    expect(find.text('View Bag'), findsOneWidget);
  });
}
