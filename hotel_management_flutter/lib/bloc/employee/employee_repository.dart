import 'package:hotel_management_client/hotel_management_client.dart';

import '../../main.dart';

class EmployeeRepository {
  Future<Employee> createEmployee({
    required String username,
    required String password,
    required String realName,
    required String phone,
    required String position,
    String? email,
  }) async {
    try {
      return await client.employee.createEmployee(
        username,
        password,
        realName,
        phone,
        position,
        email,
      );
    } catch (e) {
      throw Exception('创建员工失败: $e');
    }
  }

  Future<bool> deleteEmployee(int id) async {
    try {
      return await client.employee.deleteEmployee(id);
    } catch (e) {
      throw Exception('删除员工失败: $e');
    }
  }

  Future<List<Employee>> getAllEmployees() async {
    try {
      return await client.employee.getAllEmployees();
    } catch (e) {
      throw Exception('获取员工列表失败: $e');
    }
  }

  Future<Employee?> getEmployeeById(int id) async {
    try {
      return await client.employee.getEmployeeById(id);
    } catch (e) {
      throw Exception('获取员工信息失败: $e');
    }
  }

  Future<Employee> updateEmployee({
    required int id,
    String? realName,
    String? phone,
    String? position,
    String? email,
  }) async {
    try {
      return await client.employee.updateEmployee(
        id,
        realName,
        phone,
        position,
        email,
      );
    } catch (e) {
      throw Exception('更新员工信息失败: $e');
    }
  }
}
