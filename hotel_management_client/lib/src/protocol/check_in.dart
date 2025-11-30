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

abstract class CheckIn implements _i1.SerializableModel {
  CheckIn._({
    this.id,
    required this.reservationId,
    required this.roomId,
    required this.checkInTime,
    this.checkOutTime,
    required this.status,
    required this.actualGuests,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CheckIn({
    int? id,
    required int reservationId,
    required int roomId,
    required DateTime checkInTime,
    DateTime? checkOutTime,
    required String status,
    required int actualGuests,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _CheckInImpl;

  factory CheckIn.fromJson(Map<String, dynamic> jsonSerialization) {
    return CheckIn(
      id: jsonSerialization['id'] as int?,
      reservationId: jsonSerialization['reservationId'] as int,
      roomId: jsonSerialization['roomId'] as int,
      checkInTime:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['checkInTime']),
      checkOutTime: jsonSerialization['checkOutTime'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['checkOutTime']),
      status: jsonSerialization['status'] as String,
      actualGuests: jsonSerialization['actualGuests'] as int,
      notes: jsonSerialization['notes'] as String?,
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

  /// 预订ID
  int reservationId;

  /// 客房ID
  int roomId;

  /// 入住时间
  DateTime checkInTime;

  /// 退房时间
  DateTime? checkOutTime;

  /// 入住状态（checked_in: 已入住, checked_out: 已退房）
  String status;

  /// 实际入住人数
  int actualGuests;

  /// 备注
  String? notes;

  /// 创建时间
  DateTime createdAt;

  /// 更新时间
  DateTime updatedAt;

  /// Returns a shallow copy of this [CheckIn]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CheckIn copyWith({
    int? id,
    int? reservationId,
    int? roomId,
    DateTime? checkInTime,
    DateTime? checkOutTime,
    String? status,
    int? actualGuests,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'reservationId': reservationId,
      'roomId': roomId,
      'checkInTime': checkInTime.toJson(),
      if (checkOutTime != null) 'checkOutTime': checkOutTime?.toJson(),
      'status': status,
      'actualGuests': actualGuests,
      if (notes != null) 'notes': notes,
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

class _CheckInImpl extends CheckIn {
  _CheckInImpl({
    int? id,
    required int reservationId,
    required int roomId,
    required DateTime checkInTime,
    DateTime? checkOutTime,
    required String status,
    required int actualGuests,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          reservationId: reservationId,
          roomId: roomId,
          checkInTime: checkInTime,
          checkOutTime: checkOutTime,
          status: status,
          actualGuests: actualGuests,
          notes: notes,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [CheckIn]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CheckIn copyWith({
    Object? id = _Undefined,
    int? reservationId,
    int? roomId,
    DateTime? checkInTime,
    Object? checkOutTime = _Undefined,
    String? status,
    int? actualGuests,
    Object? notes = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CheckIn(
      id: id is int? ? id : this.id,
      reservationId: reservationId ?? this.reservationId,
      roomId: roomId ?? this.roomId,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime:
          checkOutTime is DateTime? ? checkOutTime : this.checkOutTime,
      status: status ?? this.status,
      actualGuests: actualGuests ?? this.actualGuests,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
