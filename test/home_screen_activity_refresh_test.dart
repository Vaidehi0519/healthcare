import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:healthcare/ui/screens/home/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('home screen reloads cart count when app resumes', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'healthcare_cart_count': 0});

    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('0 items in cart'), findsOneWidget);

    SharedPreferences.setMockInitialValues({'healthcare_cart_count': 2});
    await SharedPreferences.getInstance();

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(find.text('2 items in cart'), findsOneWidget);
  });
}
