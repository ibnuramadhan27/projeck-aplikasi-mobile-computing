import 'package:shared_preferences/shared_preferences.dart';

class Session {
  static const _kUserId = "user_id";
  static const _kEmail = "email";
  static const _kUsername = "username";
  static const _kToken = "token";

  static Future<void> saveLogin({
    required int userId,
    required String email,
    required String username,
    required String token,
  }) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setInt(_kUserId, userId);
    await sp.setString(_kEmail, email);
    await sp.setString(_kUsername, username);
    await sp.setString(_kToken, token);
  }

  static Future<int?> userId() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getInt(_kUserId);
  }

  static Future<String?> email() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_kEmail);
  }

  static Future<String?> username() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getString(_kUsername);
  }

  static Future<void> logout() async {
    final sp = await SharedPreferences.getInstance();
    await sp.clear();
  }
}
