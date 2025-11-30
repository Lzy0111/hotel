import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _keyUserType = 'user_type';
  static const String _keyUserId = 'user_id';

  static Future<void> saveLoginInfo({
    required String userType,
    required int userId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserType, userType);
    await prefs.setInt(_keyUserId, userId);
  }

  static Future<String?> getUserType() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserType);
  }

  static Future<int?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyUserId);
  }

  static Future<void> clearLoginInfo() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserType);
    await prefs.remove(_keyUserId);
  }

  static Future<bool> isLoggedIn() async {
    final userType = await getUserType();
    return userType != null;
  }
}

