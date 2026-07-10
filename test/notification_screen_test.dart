import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthcare/ui/screens/notification/notification_screen.dart';

void main() {
  testWidgets('notification screen can mark all alerts as read', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: NotificationScreen()));
    await tester.pumpAndSettle();

    final texts = tester.allWidgets
        .whereType<Text>()
        .map((w) => w.data)
        .toList();
    debugPrint('rendered texts: $texts');

    expect(find.byType(Scaffold), findsOneWidget);
    expect(find.text('Mark all read'), findsOneWidget);

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();

    expect(find.text('You’re all caught up'), findsOneWidget);
  });
}
