import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:farminghelper/main.dart';

void main() {
  testWidgets('FarmEase app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FarmEaseApp());
    expect(find.text('FarmEase'), findsWidgets);
  });
}
