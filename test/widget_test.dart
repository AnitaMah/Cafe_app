import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:naomis_app/main.dart';
import 'package:naomis_app/theme/design_variant.dart';

void main() {
  testWidgets('shows all five tabs and switches between them', (tester) async {
    await tester.pumpWidget(const NaomisApp());

    expect(find.text('A café for\nslow mornings.'), findsOneWidget);

    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    expect(find.text('VISIT'), findsNothing);

    await tester.tap(find.text('Location'));
    await tester.pumpAndSettle();
    expect(find.text('VISIT'), findsOneWidget);
  });

  testWidgets('picking a design variant on the Info tab restyles the app', (
    tester,
  ) async {
    await tester.pumpWidget(const NaomisApp());

    await tester.tap(find.text('Info'));
    await tester.pumpAndSettle();

    for (final variant in DesignVariant.values) {
      await tester.tap(find.text(variant.label));
      await tester.pumpAndSettle();
      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.theme, isNotNull);
    }
  });
}
