import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class AdminEndpoint extends Endpoint {
  Future<Admin?> getAdminById(Session session, int id) async {
    return await Admin.db.findById(session, id);
  }

  Future<List<Admin>> getAllAdmins(Session session) async {
    return await Admin.db.find(session);
  }

  Future<Admin?> getAdminByUsername(Session session, String username) async {
    return await Admin.db.findFirstRow(
      session,
      where: (a) => a.username.equals(username),
    );
  }

  Future<Admin> updateAdmin(
    Session session,
    int id,
    String? realName,
    String? phone,
    String? email,
  ) async {
    final admin = await Admin.db.findById(session, id);
    if (admin == null) {
      throw Exception('管理员不存在');
    }

    if (realName != null) admin.realName = realName;
    if (phone != null) admin.phone = phone;
    if (email != null) admin.email = email;
    admin.updatedAt = DateTime.now();

    return await Admin.db.updateRow(session, admin);
  }

  Future<bool> changePassword(
    Session session,
    int id,
    String oldPassword,
    String newPassword,
  ) async {
    final admin = await Admin.db.findById(session, id);
    if (admin == null) {
      throw Exception('管理员不存在');
    }

    final oldHashedPassword = md5.convert(utf8.encode(oldPassword)).toString();
    if (admin.password != oldHashedPassword) {
      throw Exception('原密码错误');
    }

    final newHashedPassword = md5.convert(utf8.encode(newPassword)).toString();
    admin.password = newHashedPassword;
    admin.updatedAt = DateTime.now();

    await Admin.db.updateRow(session, admin);
    return true;
  }
}

