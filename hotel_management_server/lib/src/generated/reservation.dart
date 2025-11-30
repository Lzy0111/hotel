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

abstract class Reservation
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = ReservationTable();

  static const db = ReservationRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static ReservationInclude include() {
    return ReservationInclude._();
  }

  static ReservationIncludeList includeList({
    _i1.WhereExpressionBuilder<ReservationTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReservationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReservationTable>? orderByList,
    ReservationInclude? include,
  }) {
    return ReservationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Reservation.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Reservation.t),
      include: include,
    );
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

class ReservationTable extends _i1.Table<int?> {
  ReservationTable({super.tableRelation}) : super(tableName: 'reservation') {
    userId = _i1.ColumnInt(
      'userId',
      this,
    );
    roomId = _i1.ColumnInt(
      'roomId',
      this,
    );
    checkInDate = _i1.ColumnDateTime(
      'checkInDate',
      this,
    );
    checkOutDate = _i1.ColumnDateTime(
      'checkOutDate',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    guestName = _i1.ColumnString(
      'guestName',
      this,
    );
    guestPhone = _i1.ColumnString(
      'guestPhone',
      this,
    );
    notes = _i1.ColumnString(
      'notes',
      this,
    );
    totalPrice = _i1.ColumnDouble(
      'totalPrice',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  /// 用户ID
  late final _i1.ColumnInt userId;

  /// 客房ID
  late final _i1.ColumnInt roomId;

  /// 入住日期
  late final _i1.ColumnDateTime checkInDate;

  /// 退房日期
  late final _i1.ColumnDateTime checkOutDate;

  /// 预订状态（pending: 待确认, confirmed: 已确认, cancelled: 已取消, completed: 已完成）
  late final _i1.ColumnString status;

  /// 客人姓名
  late final _i1.ColumnString guestName;

  /// 客人手机号
  late final _i1.ColumnString guestPhone;

  /// 备注
  late final _i1.ColumnString notes;

  /// 总价
  late final _i1.ColumnDouble totalPrice;

  /// 创建时间
  late final _i1.ColumnDateTime createdAt;

  /// 更新时间
  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        userId,
        roomId,
        checkInDate,
        checkOutDate,
        status,
        guestName,
        guestPhone,
        notes,
        totalPrice,
        createdAt,
        updatedAt,
      ];
}

class ReservationInclude extends _i1.IncludeObject {
  ReservationInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Reservation.t;
}

class ReservationIncludeList extends _i1.IncludeList {
  ReservationIncludeList._({
    _i1.WhereExpressionBuilder<ReservationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Reservation.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Reservation.t;
}

class ReservationRepository {
  const ReservationRepository._();

  /// Returns a list of [Reservation]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<Reservation>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ReservationTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ReservationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReservationTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Reservation>(
      where: where?.call(Reservation.t),
      orderBy: orderBy?.call(Reservation.t),
      orderByList: orderByList?.call(Reservation.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Reservation] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<Reservation?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ReservationTable>? where,
    int? offset,
    _i1.OrderByBuilder<ReservationTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ReservationTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Reservation>(
      where: where?.call(Reservation.t),
      orderBy: orderBy?.call(Reservation.t),
      orderByList: orderByList?.call(Reservation.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Reservation] by its [id] or null if no such row exists.
  Future<Reservation?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Reservation>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Reservation]s in the list and returns the inserted rows.
  ///
  /// The returned [Reservation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Reservation>> insert(
    _i1.Session session,
    List<Reservation> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Reservation>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Reservation] and returns the inserted row.
  ///
  /// The returned [Reservation] will have its `id` field set.
  Future<Reservation> insertRow(
    _i1.Session session,
    Reservation row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Reservation>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Reservation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Reservation>> update(
    _i1.Session session,
    List<Reservation> rows, {
    _i1.ColumnSelections<ReservationTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Reservation>(
      rows,
      columns: columns?.call(Reservation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Reservation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Reservation> updateRow(
    _i1.Session session,
    Reservation row, {
    _i1.ColumnSelections<ReservationTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Reservation>(
      row,
      columns: columns?.call(Reservation.t),
      transaction: transaction,
    );
  }

  /// Deletes all [Reservation]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Reservation>> delete(
    _i1.Session session,
    List<Reservation> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Reservation>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Reservation].
  Future<Reservation> deleteRow(
    _i1.Session session,
    Reservation row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Reservation>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Reservation>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ReservationTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Reservation>(
      where: where(Reservation.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ReservationTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Reservation>(
      where: where?.call(Reservation.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
