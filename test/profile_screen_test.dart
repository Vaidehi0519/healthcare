import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthcare/ui/screens/profile/profile_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('profile screen shows edit profile action', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));

    expect(find.byKey(const ValueKey('edit-profile-toggle')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('edit-profile-toggle')));
    await tester.pumpAndSettle();

    expect(find.text('Update Profile'), findsOneWidget);
  });

  testWidgets('profile menu opens appointment and FAQ detail screens', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'healthcare_appointments': ['Dr. Rishi • Mon 09:00 AM'],
    });

    await tester.pumpWidget(const MaterialApp(home: ProfileScreen()));
    await tester.pumpAndSettle();

    await tester.dragUntilVisible(
      find.text('Appointment'),
      find.byType(SingleChildScrollView),
      const Offset(0, -100),
    );
    await tester.tap(find.text('Appointment'));
    await tester.pumpAndSettle();

    expect(find.text('Scheduled Appointments'), findsOneWidget);
    expect(find.text('Dr. Rishi • Mon 09:00 AM'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('FAQs'));
    await tester.pumpAndSettle();

    expect(find.text('FAQs'), findsOneWidget);
    expect(find.text('How do I book an appointment?'), findsOneWidget);
  });
}
