import 'package:flutter_test/flutter_test.dart';
import 'package:healthcare/services/profile_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('profile settings persist across saves', () async {
    await ProfileService.saveProfile(
      name: 'Ruchita',
      email: 'ruchita@example.com',
    );
    await ProfileService.saveSettings(
      remindersEnabled: false,
      privateModeEnabled: true,
    );

    final name = await ProfileService.getName();
    final email = await ProfileService.getEmail();
    final reminders = await ProfileService.getHealthRemindersEnabled();
    final privateMode = await ProfileService.getPrivateModeEnabled();

    expect(name, 'Ruchita');
    expect(email, 'ruchita@example.com');
    expect(reminders, isFalse);
    expect(privateMode, isTrue);
  });
}
