import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_project/main.dart';
import 'package:flutter_project/screens/decoration_box_screen.dart';

void main() {
  testWidgets('Navigates from FirstScreen to SecondScreen and back', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Week7LabApp());

    expect(find.text('First Screen'), findsOneWidget);
    expect(find.text('Next Screen'), findsOneWidget);

    await tester.tap(find.text('Next Screen'));
    await tester.pumpAndSettle();

    expect(find.text('Second Screen'), findsOneWidget);
    expect(find.byType(FlutterLogo), findsOneWidget);
    expect(find.text('Prev'), findsOneWidget);

    await tester.tap(find.text('Prev'));
    await tester.pumpAndSettle();

    expect(find.text('First Screen'), findsOneWidget);
  });

  testWidgets('DecorationBoxScreen renders title and decorated container', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DecorationBoxScreen()));

    expect(find.text('Decoration Box Example'), findsOneWidget);
    expect(find.byType(Container), findsOneWidget);
  });
}
