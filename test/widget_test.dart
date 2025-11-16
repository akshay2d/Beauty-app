import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:beauty_provider/main.dart';  // FIXED: Your pubspec name

void main() {
  testWidgets('Provider app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const BeautyProApp());  // Your class

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}