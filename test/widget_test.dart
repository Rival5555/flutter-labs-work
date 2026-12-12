import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_project/main.dart';

void main() {
  testWidgets('FlutterThemesApp toggles between Light and Dark themes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FlutterThemesApp());

    expect(find.text('Flutter Themes'), findsOneWidget);
    expect(find.text('Light Theme Active'), findsOneWidget);
    expect(find.byIcon(Icons.toggle_off), findsOneWidget);

    await tester.tap(find.byType(IconButton));
    await tester.pumpAndSettle();

    expect(find.text('Dark Theme Active'), findsOneWidget);
    expect(find.byIcon(Icons.toggle_on), findsOneWidget);
  });
}
