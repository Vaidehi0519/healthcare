import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthcare/ui/screens/top_doctors/doctor_detail_screen.dart';
import 'package:healthcare/ui/screens/top_doctors/top_doctors_screen.dart';

void main() {
  testWidgets('book appointment shows confirmation', (tester) async {
    final doctor = DoctorData(
      name: 'Dr. Rishi',
      specialty: 'Cardiologist',
      imageAsset: 'assets/onboarding_doctor_male.png',
      backgroundColor: const Color(0xFFEAF3F7),
    );

    await tester.pumpWidget(
      MaterialApp(home: DoctorDetailScreen(doctor: doctor)),
    );
    await tester.pumpAndSettle();

    await tester.dragUntilVisible(
      find.text('03:00 PM'),
      find.byType(SingleChildScrollView),
      const Offset(0, -100),
    );
    await tester.tap(find.text('03:00 PM'));

    await tester.dragUntilVisible(
      find.text('Book Appointment'),
      find.byType(SingleChildScrollView),
      const Offset(0, -100),
    );
    await tester.tap(find.text('Book Appointment'));
    await tester.pump();

    expect(find.textContaining('Appointment booked'), findsAtLeastNWidgets(1));
  });
}
