import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:example/main.dart';

void main() {
  testWidgets('Example renders package demo', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Demo(),
      ),
    );
    await tester.pump();

    expect(find.text('Animation'), findsOneWidget);
  });
}
