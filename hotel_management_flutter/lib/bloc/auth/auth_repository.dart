import 'package:hotel_management_client/hotel_management_client.dart';

import '../../main.dart';
import '../../utils/auth_service.dart';

class AuthRepository {
  Future<int?> getUserId() async {
    return await AuthService.getUserId();
  }

  Future<String?> getUserType() async {
    return await AuthService.getUserType();
  }

  Future<bool> isLoggedIn() async {
    return await AuthService.isLoggedIn();
  }

  Future<AuthResult> login({
    required String username,
    required String password,
  }) async {
    final loginMethods = [
      () => client.auth.loginAdmin(username, password),
      () => client.auth.loginEmployee(username, password),
      () => client.auth.loginUser(username, password),
    ];

    AuthResult? lastResult;

    for (final loginMethod in loginMethods) {
      try {
        final result = await loginMethod();
        lastResult = result;

        if (result.success) {
          await _saveLoginInfoIfValid(result);
          return result;
        }
      } catch (e) {
        continue;
      }
    }

    return lastResult ??
        AuthResult(
          success: false,
          message: '用户名或密码错误',
        );
  }

  Future<void> logout() async {
    await AuthService.clearLoginInfo();
  }

  Future<AuthResult> register({
    required String username,
    required String password,
    required String realName,
    required String phone,
    String? email,
  }) async {
    try {
      await client.user.registerUser(
        username,
        password,
        realName,
        phone,
        email,
      );

      final loginResult = await client.auth.loginUser(username, password);
      await _saveLoginInfoIfValid(loginResult);

      return loginResult;
    } catch (e) {
      return AuthResult(
        success: false,
        message: '注册失败: ${e.toString()}',
      );
    }
  }

  Future<void> _saveLoginInfoIfValid(AuthResult result) async {
    if (result.success && result.userType != null && result.userId != null) {
      await AuthService.saveLoginInfo(
        userType: result.userType!,
        userId: result.userId!,
      );
    }
  }
}
