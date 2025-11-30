import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class UserEndpoint extends Endpoint {
  Future<User> registerUser(
    Session session,
    String username,
    String password,
    String realName,
    String phone,
    String? email,
  ) async {
    final existingUser = await User.db.findFirstRow(
      session,
      where: (u) => u.username.equals(username),
    );

    if (existingUser != null) {
      throw Exception('用户名已存在');
    }

    final hashedPassword = md5.convert(utf8.encode(password)).toString();

    final user = User(
      username: username,
      password: hashedPassword,
      realName: realName,
      phone: phone,
      email: email,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return await User.db.insertRow(session, user);
  }

  Future<List<User>> getAllUsers(Session session) async {
    return await User.db.find(session);
  }

  Future<User?> getUserById(Session session, int id) async {
    return await User.db.findById(session, id);
  }

  Future<User> updateUser(
    Session session,
    int id,
    String? realName,
    String? phone,
    String? email,
  ) async {
    final user = await User.db.findById(session, id);
    if (user == null) {
      throw Exception('用户不存在');
    }

    if (realName != null) user.realName = realName;
    if (phone != null) user.phone = phone;
    if (email != null) user.email = email;
    user.updatedAt = DateTime.now();

    return await User.db.updateRow(session, user);
  }

  Future<bool> deleteUser(Session session, int id) async {
    final user = await User.db.findById(session, id);
    if (user == null) {
      return false;
    }
    await User.db.deleteRow(session, user);
    return true;
  }

  Future<bool> changePassword(
    Session session,
    int id,
    String oldPassword,
    String newPassword,
  ) async {
    final user = await User.db.findById(session, id);
    if (user == null) {
      throw Exception('用户不存在');
    }

    final oldHashedPassword = md5.convert(utf8.encode(oldPassword)).toString();
    if (user.password != oldHashedPassword) {
      throw Exception('原密码错误');
    }

    final newHashedPassword = md5.convert(utf8.encode(newPassword)).toString();
    user.password = newHashedPassword;
    user.updatedAt = DateTime.now();

    await User.db.updateRow(session, user);
    return true;
  }
}

