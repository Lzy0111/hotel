import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class AuthEndpoint extends Endpoint {
  Future<AuthResult> loginUser(
    Session session,
    String username,
    String password,
  ) async {
    try {
      final user = await User.db.findFirstRow(
        session,
        where: (u) => u.username.equals(username),
      );

      if (user == null) {
        return AuthResult(
          success: false,
          message: '用户名不存在',
          userType: null,
          userId: null,
        );
      }

      final hashedPassword = md5.convert(utf8.encode(password)).toString();
      if (user.password != hashedPassword) {
        return AuthResult(
          success: false,
          message: '密码错误',
          userType: null,
          userId: null,
        );
      }

      return AuthResult(
        success: true,
        message: '登录成功',
        userType: 'user',
        userId: user.id,
      );
    } catch (e) {
      return AuthResult(
        success: false,
        message: '登录失败: $e',
        userType: null,
        userId: null,
      );
    }
  }

  Future<AuthResult> loginEmployee(
    Session session,
    String username,
    String password,
  ) async {
    try {
      final employee = await Employee.db.findFirstRow(
        session,
        where: (e) => e.username.equals(username),
      );

      if (employee == null) {
        return AuthResult(
          success: false,
          message: '用户名不存在',
          userType: null,
          userId: null,
        );
      }

      final hashedPassword = md5.convert(utf8.encode(password)).toString();
      if (employee.password != hashedPassword) {
        return AuthResult(
          success: false,
          message: '密码错误',
          userType: null,
          userId: null,
        );
      }

      return AuthResult(
        success: true,
        message: '登录成功',
        userType: 'employee',
        userId: employee.id,
      );
    } catch (e) {
      return AuthResult(
        success: false,
        message: '登录失败: $e',
        userType: null,
        userId: null,
      );
    }
  }

  Future<AuthResult> loginAdmin(
    Session session,
    String username,
    String password,
  ) async {
    try {
      final admin = await Admin.db.findFirstRow(
        session,
        where: (a) => a.username.equals(username),
      );

      if (admin == null) {
        return AuthResult(
          success: false,
          message: '管理员用户名不存在',
          userType: null,
          userId: null,
        );
      }

      final hashedPassword = md5.convert(utf8.encode(password)).toString();
      if (admin.password != hashedPassword) {
        return AuthResult(
          success: false,
          message: '密码错误',
          userType: null,
          userId: null,
        );
      }

      return AuthResult(
        success: true,
        message: '登录成功',
        userType: 'admin',
        userId: admin.id,
      );
    } catch (e) {
      return AuthResult(
        success: false,
        message: '登录失败: $e',
        userType: null,
        userId: null,
      );
    }
  }
}

