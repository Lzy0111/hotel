import 'package:hotel_management_client/hotel_management_client.dart';

import '../../main.dart';

class UserRepository {
  Future<List<User>> getAllUsers() async {
    try {
      return await client.user.getAllUsers();
    } catch (e) {
      throw Exception('获取用户列表失败: $e');
    }
  }

  Future<User?> getUserById(int id) async {
    try {
      return await client.user.getUserById(id);
    } catch (e) {
      throw Exception('获取用户信息失败: $e');
    }
  }

  Future<User> updateUser({
    required int id,
    String? realName,
    String? phone,
    String? email,
  }) async {
    try {
      return await client.user.updateUser(
        id,
        realName,
        phone,
        email,
      );
    } catch (e) {
      throw Exception('更新用户信息失败: $e');
    }
  }

  Future<bool> deleteUser(int id) async {
    try {
      return await client.user.deleteUser(id);
    } catch (e) {
      throw Exception('删除用户失败: $e');
    }
  }
}

