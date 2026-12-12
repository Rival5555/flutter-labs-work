import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_project/main.dart';

void main() {
  testWidgets('CardsAndAvatarsApp renders avatars, AppBar avatar, and cards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CardsAndAvatarsApp());

    expect(find.text('Cards & Avatars'), findsOneWidget);
    expect(find.byType(CircleAvatar), findsNWidgets(3));
    expect(find.text('Asset Image'), findsOneWidget);
    expect(find.text('Network Image'), findsOneWidget);
    expect(find.text('Compact Quick Actions'), findsOneWidget);
    expect(find.text('Medium Media Controls'), findsOneWidget);
    expect(find.text('Large Dashboard Overview'), findsOneWidget);
  });
}
