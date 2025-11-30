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

abstract class HotelInfo implements _i1.SerializableModel {
  HotelInfo._({
    this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.phone,
    this.email,
    required this.createdAt,
    required this.updatedAt,
  });

  factory HotelInfo({
    int? id,
    required String name,
    required String description,
    required String address,
    required String phone,
    String? email,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _HotelInfoImpl;

  factory HotelInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return HotelInfo(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      address: jsonSerialization['address'] as String,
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

  /// 酒店名称
  String name;

  /// 酒店简介
  String description;

  /// 地址
  String address;

  /// 联系电话
  String phone;

  /// 邮箱
  String? email;

  /// 创建时间
  DateTime createdAt;

  /// 更新时间
  DateTime updatedAt;

  /// Returns a shallow copy of this [HotelInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  HotelInfo copyWith({
    int? id,
    String? name,
    String? description,
    String? address,
    String? phone,
    String? email,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      'address': address,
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

class _HotelInfoImpl extends HotelInfo {
  _HotelInfoImpl({
    int? id,
    required String name,
    required String description,
    required String address,
    required String phone,
    String? email,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          name: name,
          description: description,
          address: address,
          phone: phone,
          email: email,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [HotelInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  HotelInfo copyWith({
    Object? id = _Undefined,
    String? name,
    String? description,
    String? address,
    String? phone,
    Object? email = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HotelInfo(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      address: address ?? this.address,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
