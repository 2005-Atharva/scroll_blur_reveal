// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:scroll_blur_reveal/scroll_blur_reveal.dart';

void main() {
  testWidgets('Reveal demo renders its headline', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: BlurRevealText(
            'Turn every scroll into a moment.',
            animate: false,
            style: TextStyle(fontSize: 44),
          ),
        ),
      ),
    );

    expect(find.text('Turn every scroll into a moment.'), findsOneWidget);
  });

  testWidgets('BottomBlur renders child even when no shader asset is available',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: BottomBlur(
            child: Text('Bottom blur child'),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Bottom blur child'), findsOneWidget);
  });
}
