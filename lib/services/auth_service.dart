import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _authKey = 'is_logged_in';
  static const String _emailKey = 'registered_email';
  static const String _passwordKey = 'registered_password';

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_authKey) ?? false;
  }

  static Future<bool> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final registeredEmail = prefs.getString(_emailKey);
    final registeredPassword = prefs.getString(_passwordKey);
    if (registeredEmail == null && registeredPassword == null) {
      await prefs.setBool(_authKey, true);
      return true;
    }

    final isValid = registeredEmail == email && registeredPassword == password;
    if (isValid) {
      await prefs.setBool(_authKey, true);
    }
    return isValid;
  }

  static Future<bool> register({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_emailKey, email);
    await prefs.setString(_passwordKey, password);
    await prefs.setBool(_authKey, true);
    return true;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_authKey, false);
  }
}
