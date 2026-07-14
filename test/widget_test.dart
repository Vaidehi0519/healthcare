import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:healthcare/main.dart';

void main() {
  testWidgets('shows splash before onboarding', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const HealthcareApp());

    expect(find.text('Healthcare'), findsOneWidget);
    expect(find.text('skip'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('skip'), findsOneWidget);
    expect(
      find.text('Find a lot of specialist\ndoctors in one place'),
      findsOneWidget,
    );

    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();

    expect(
      find.text('Get advice only from a\ndoctor you believe in.'),
      findsOneWidget,
    );

    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();

    expect(find.text("Let's get started!"), findsOneWidget);
    expect(find.text('Login to Stay healthy and fit'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.text('Sign in with Google'), findsOneWidget);
    expect(find.text('Sign in with Facebook'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('welcome !'), findsOneWidget);
    expect(find.text('Ruchita'), findsOneWidget);
    expect(find.text('Health article'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);

    await tester.tap(find.text('Top Doctors'));
    await tester.pumpAndSettle();

    expect(find.text('Top Doctors'), findsOneWidget);
    expect(find.text('Dr. Rishi'), findsOneWidget);
    expect(find.text('Dr. Vaamana'), findsOneWidget);

    await tester.tap(find.text('Dr. Rishi'));
    await tester.pumpAndSettle();

    expect(find.text('Doctor Detail'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Book Appointment'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();

    expect(find.text('Top Doctors'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back_ios_new));
    await tester.pumpAndSettle();

    expect(find.text('welcome !'), findsOneWidget);

    await tester.tap(find.text('Reports'));
    await tester.pumpAndSettle();

    expect(find.text('Heart rate'), findsOneWidget);
    expect(find.text('97'), findsOneWidget);
    expect(find.text('Latest report'), findsOneWidget);
    expect(find.text('General report'), findsNWidgets(2));

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('Ruchita'), findsOneWidget);
    expect(find.text('215bpm'), findsOneWidget);
    expect(find.text('My Saved'), findsOneWidget);
    expect(find.text('Payment Method'), findsOneWidget);
  });
}
