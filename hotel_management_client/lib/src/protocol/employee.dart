/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;

abstract class Employee implements _i1.SerializableModel {
  Employee._({
    this.id,
    required this.username,
    required this.password,
    required this.realName,
    required this.phone,
    this.email,
    required this.position,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Employee({
    int? id,
    required String username,
    required String password,
    required String realName,
    required String phone,
    String? email,
    required String position,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _EmployeeImpl;

  factory Employee.fromJson(Map<String, dynamic> jsonSerialization) {
    return Employee(
      id: jsonSerialization['id'] as int?,
      username: jsonSerialization['username'] as String,
      password: jsonSerialization['password'] as String,
      realName: jsonSerialization['realName'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String?,
      position: jsonSerialization['position'] as String,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// 用户名
  String username;

  /// 密码（加密存储）
  String password;

  /// 真实姓名
  String realName;

  /// 手机号
  String phone;

  /// 邮箱
  String? email;

  /// 职位
  String position;

  /// 创建时间
  DateTime createdAt;

  /// 更新时间
  DateTime updatedAt;

  /// Returns a shallow copy of this [Employee]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Employee copyWith({
    int? id,
    String? username,
    String? password,
    String? realName,
    String? phone,
    String? email,
    String? position,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'username': username,
      'password': password,
      'realName': realName,
      'phone': phone,
      if (email != null) 'email': email,
      'position': position,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EmployeeImpl extends Employee {
  _EmployeeImpl({
    int? id,
    required String username,
    required String password,
    required String realName,
    required String phone,
    String? email,
    required String position,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          username: username,
          password: password,
          realName: realName,
          phone: phone,
          email: email,
          position: position,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [Employee]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Employee copyWith({
    Object? id = _Undefined,
    String? username,
    String? password,
    String? realName,
    String? phone,
    Object? email = _Undefined,
    String? position,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Employee(
      id: id is int? ? id : this.id,
      username: username ?? this.username,
      password: password ?? this.password,
      realName: realName ?? this.realName,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      position: position ?? this.position,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
