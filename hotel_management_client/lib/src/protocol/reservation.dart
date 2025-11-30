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

abstract class Reservation implements _i1.SerializableModel {
  Reservation._({
    this.id,
    this.userId,
    required this.roomId,
    required this.checkInDate,
    required this.checkOutDate,
    required this.status,
    required this.guestName,
    required this.guestPhone,
    this.notes,
    required this.totalPrice,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Reservation({
    int? id,
    int? userId,
    required int roomId,
    required DateTime checkInDate,
    required DateTime checkOutDate,
    required String status,
    required String guestName,
    required String guestPhone,
    String? notes,
    required double totalPrice,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ReservationImpl;

  factory Reservation.fromJson(Map<String, dynamic> jsonSerialization) {
    return Reservation(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int?,
      roomId: jsonSerialization['roomId'] as int,
      checkInDate:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['checkInDate']),
      checkOutDate:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['checkOutDate']),
      status: jsonSerialization['status'] as String,
      guestName: jsonSerialization['guestName'] as String,
      guestPhone: jsonSerialization['guestPhone'] as String,
      notes: jsonSerialization['notes'] as String?,
      totalPrice: (jsonSerialization['totalPrice'] as num).toDouble(),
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

  /// 用户ID
  int? userId;

  /// 客房ID
  int roomId;

  /// 入住日期
  DateTime checkInDate;

  /// 退房日期
  DateTime checkOutDate;

  /// 预订状态（pending: 待确认, confirmed: 已确认, cancelled: 已取消, completed: 已完成）
  String status;

  /// 客人姓名
  String guestName;

  /// 客人手机号
  String guestPhone;

  /// 备注
  String? notes;

  /// 总价
  double totalPrice;

  /// 创建时间
  DateTime createdAt;

  /// 更新时间
  DateTime updatedAt;

  /// Returns a shallow copy of this [Reservation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Reservation copyWith({
    int? id,
    int? userId,
    int? roomId,
    DateTime? checkInDate,
    DateTime? checkOutDate,
    String? status,
    String? guestName,
    String? guestPhone,
    String? notes,
    double? totalPrice,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      if (userId != null) 'userId': userId,
      'roomId': roomId,
      'checkInDate': checkInDate.toJson(),
      'checkOutDate': checkOutDate.toJson(),
      'status': status,
      'guestName': guestName,
      'guestPhone': guestPhone,
      if (notes != null) 'notes': notes,
      'totalPrice': totalPrice,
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

class _ReservationImpl extends Reservation {
  _ReservationImpl({
    int? id,
    int? userId,
    required int roomId,
    required DateTime checkInDate,
    required DateTime checkOutDate,
    required String status,
    required String guestName,
    required String guestPhone,
    String? notes,
    required double totalPrice,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          userId: userId,
          roomId: roomId,
          checkInDate: checkInDate,
          checkOutDate: checkOutDate,
          status: status,
          guestName: guestName,
          guestPhone: guestPhone,
          notes: notes,
          totalPrice: totalPrice,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [Reservation]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Reservation copyWith({
    Object? id = _Undefined,
    Object? userId = _Undefined,
    int? roomId,
    DateTime? checkInDate,
    DateTime? checkOutDate,
    String? status,
    String? guestName,
    String? guestPhone,
    Object? notes = _Undefined,
    double? totalPrice,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Reservation(
      id: id is int? ? id : this.id,
      userId: userId is int? ? userId : this.userId,
      roomId: roomId ?? this.roomId,
      checkInDate: checkInDate ?? this.checkInDate,
      checkOutDate: checkOutDate ?? this.checkOutDate,
      status: status ?? this.status,
      guestName: guestName ?? this.guestName,
      guestPhone: guestPhone ?? this.guestPhone,
      notes: notes is String? ? notes : this.notes,
      totalPrice: totalPrice ?? this.totalPrice,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
