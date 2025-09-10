import 'package:shared_preferences/shared_preferences.dart';

class UserPrefs {
  static Future<void> setSetupDone(bool done) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("setup_done", done);
  }

  static Future<bool> isSetupDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("setup_done") ?? false;
  }
}
