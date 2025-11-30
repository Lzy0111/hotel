import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class EmployeeEndpoint extends Endpoint {
  Future<Employee> createEmployee(
    Session session,
    String username,
    String password,
    String realName,
    String phone,
    String position,
    String? email,
  ) async {
    final existingEmployee = await Employee.db.findFirstRow(
      session,
      where: (e) => e.username.equals(username),
    );

    if (existingEmployee != null) {
      throw Exception('用户名已存在');
    }

    final hashedPassword = md5.convert(utf8.encode(password)).toString();

    final employee = Employee(
      username: username,
      password: hashedPassword,
      realName: realName,
      phone: phone,
      position: position,
      email: email,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return await Employee.db.insertRow(session, employee);
  }

  Future<List<Employee>> getAllEmployees(Session session) async {
    return await Employee.db.find(session);
  }

  Future<Employee?> getEmployeeById(Session session, int id) async {
    return await Employee.db.findById(session, id);
  }

  Future<Employee> updateEmployee(
    Session session,
    int id,
    String? realName,
    String? phone,
    String? position,
    String? email,
  ) async {
    final employee = await Employee.db.findById(session, id);
    if (employee == null) {
      throw Exception('员工不存在');
    }

    if (realName != null) employee.realName = realName;
    if (phone != null) employee.phone = phone;
    if (position != null) employee.position = position;
    if (email != null) employee.email = email;
    employee.updatedAt = DateTime.now();

    return await Employee.db.updateRow(session, employee);
  }

  Future<bool> deleteEmployee(Session session, int id) async {
    final employee = await Employee.db.findById(session, id);
    if (employee == null) {
      return false;
    }
    await Employee.db.deleteRow(session, employee);
    return true;
  }
}

