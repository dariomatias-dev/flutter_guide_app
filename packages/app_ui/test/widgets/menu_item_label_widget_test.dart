import 'package:app_ui/app_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('MenuItemLabelWidget shows the icon before the label', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MenuItemLabelWidget(icon: Icons.star, label: 'Save'),
        ),
      ),
    );

    expect(
      tester.getCenter(find.byIcon(Icons.star)).dx,
      lessThan(tester.getCenter(find.text('Save')).dx),
    );
  });
}
