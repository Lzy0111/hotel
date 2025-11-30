/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;

abstract class AuthResult
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  AuthResult._({
    required this.success,
    required this.message,
    this.userType,
    this.userId,
  });

  factory AuthResult({
    required bool success,
    required String message,
    String? userType,
    int? userId,
  }) = _AuthResultImpl;

  factory AuthResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthResult(
      success: jsonSerialization['success'] as bool,
      message: jsonSerialization['message'] as String,
      userType: jsonSerialization['userType'] as String?,
      userId: jsonSerialization['userId'] as int?,
    );
  }

  /// 是否成功
  bool success;

  /// 消息
  String message;

  /// 用户类型（user, employee, admin）
  String? userType;

  /// 用户ID
  int? userId;

  /// Returns a shallow copy of this [AuthResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AuthResult copyWith({
    bool? success,
    String? message,
    String? userType,
    int? userId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      if (userType != null) 'userType': userType,
      if (userId != null) 'userId': userId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'success': success,
      'message': message,
      if (userType != null) 'userType': userType,
      if (userId != null) 'userId': userId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuthResultImpl extends AuthResult {
  _AuthResultImpl({
    required bool success,
    required String message,
    String? userType,
    int? userId,
  }) : super._(
          success: success,
          message: message,
          userType: userType,
          userId: userId,
        );

  /// Returns a shallow copy of this [AuthResult]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AuthResult copyWith({
    bool? success,
    String? message,
    Object? userType = _Undefined,
    Object? userId = _Undefined,
  }) {
    return AuthResult(
      success: success ?? this.success,
      message: message ?? this.message,
      userType: userType is String? ? userType : this.userType,
      userId: userId is int? ? userId : this.userId,
    );
  }
}
