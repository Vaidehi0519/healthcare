import 'package:flutter_test/flutter_test.dart';
import 'package:healthcare/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
  });

  test('login and logout update persisted auth state', () async {
    expect(await AuthService.isLoggedIn(), isFalse);

    await AuthService.login(email: '', password: '');
    expect(await AuthService.isLoggedIn(), isTrue);

    await AuthService.logout();
    expect(await AuthService.isLoggedIn(), isFalse);
  });
}
