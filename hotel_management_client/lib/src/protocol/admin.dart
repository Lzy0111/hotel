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

abstract class Admin implements _i1.SerializableModel {
  Admin._({
    this.id,
    required this.username,
    required this.password,
    required this.realName,
    required this.phone,
    this.email,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Admin({
    int? id,
    required String username,
    required String password,
    required String realName,
    required String phone,
    String? email,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AdminImpl;

  factory Admin.fromJson(Map<String, dynamic> jsonSerialization) {
    return Admin(
      id: jsonSerialization['id'] as int?,
      username: jsonSerialization['username'] as String,
      password: jsonSerialization['password'] as String,
      realName: jsonSerialization['realName'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String?,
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

  String username;

  String password;

  String realName;

  String phone;

  String? email;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Admin]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Admin copyWith({
    int? id,
    String? username,
    String? password,
    String? realName,
    String? phone,
    String? email,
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

class _AdminImpl extends Admin {
  _AdminImpl({
    int? id,
    required String username,
    required String password,
    required String realName,
    required String phone,
    String? email,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          username: username,
          password: password,
          realName: realName,
          phone: phone,
          email: email,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [Admin]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Admin copyWith({
    Object? id = _Undefined,
    String? username,
    String? password,
    String? realName,
    String? phone,
    Object? email = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Admin(
      id: id is int? ? id : this.id,
      username: username ?? this.username,
      password: password ?? this.password,
      realName: realName ?? this.realName,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
