import 'package:shared_preferences/shared_preferences.dart';

class ProfileService {
  static const String _nameKey = 'profile_name';
  static const String _emailKey = 'profile_email';
  static const String _remindersKey = 'health_reminders_enabled';
  static const String _privateModeKey = 'private_mode_enabled';

  static Future<void> saveProfile({
    required String name,
    required String email,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
    await prefs.setString(_emailKey, email);
  }

  static Future<void> saveSettings({
    required bool remindersEnabled,
    required bool privateModeEnabled,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_remindersKey, remindersEnabled);
    await prefs.setBool(_privateModeKey, privateModeEnabled);
  }

  static Future<String> getName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_nameKey) ?? 'Ruchita';
  }

  static Future<String> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_emailKey) ?? 'ruchita@example.com';
  }

  static Future<bool> getHealthRemindersEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_remindersKey) ?? true;
  }

  static Future<bool> getPrivateModeEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_privateModeKey) ?? false;
  }
}
