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

abstract class Room implements _i1.SerializableModel {
  Room._({
    this.id,
    required this.roomNumber,
    required this.roomTypeId,
    required this.status,
    this.floor,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Room({
    int? id,
    required String roomNumber,
    required int roomTypeId,
    required String status,
    int? floor,
    String? description,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RoomImpl;

  factory Room.fromJson(Map<String, dynamic> jsonSerialization) {
    return Room(
      id: jsonSerialization['id'] as int?,
      roomNumber: jsonSerialization['roomNumber'] as String,
      roomTypeId: jsonSerialization['roomTypeId'] as int,
      status: jsonSerialization['status'] as String,
      floor: jsonSerialization['floor'] as int?,
      description: jsonSerialization['description'] as String?,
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

  /// 房间号
  String roomNumber;

  /// 客房类型ID
  int roomTypeId;

  /// 房间状态（available: 可用, occupied: 已入住, maintenance: 维护中）
  String status;

  /// 楼层
  int? floor;

  /// 描述
  String? description;

  /// 创建时间
  DateTime createdAt;

  /// 更新时间
  DateTime updatedAt;

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Room copyWith({
    int? id,
    String? roomNumber,
    int? roomTypeId,
    String? status,
    int? floor,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'roomNumber': roomNumber,
      'roomTypeId': roomTypeId,
      'status': status,
      if (floor != null) 'floor': floor,
      if (description != null) 'description': description,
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

class _RoomImpl extends Room {
  _RoomImpl({
    int? id,
    required String roomNumber,
    required int roomTypeId,
    required String status,
    int? floor,
    String? description,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          roomNumber: roomNumber,
          roomTypeId: roomTypeId,
          status: status,
          floor: floor,
          description: description,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Room copyWith({
    Object? id = _Undefined,
    String? roomNumber,
    int? roomTypeId,
    String? status,
    Object? floor = _Undefined,
    Object? description = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Room(
      id: id is int? ? id : this.id,
      roomNumber: roomNumber ?? this.roomNumber,
      roomTypeId: roomTypeId ?? this.roomTypeId,
      status: status ?? this.status,
      floor: floor is int? ? floor : this.floor,
      description: description is String? ? description : this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
