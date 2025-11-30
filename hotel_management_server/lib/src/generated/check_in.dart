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

abstract class CheckIn
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = CheckInTable();

  static const db = CheckInRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static CheckInInclude include() {
    return CheckInInclude._();
  }

  static CheckInIncludeList includeList({
    _i1.WhereExpressionBuilder<CheckInTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CheckInTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CheckInTable>? orderByList,
    CheckInInclude? include,
  }) {
    return CheckInIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CheckIn.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(CheckIn.t),
      include: include,
    );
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

class CheckInTable extends _i1.Table<int?> {
  CheckInTable({super.tableRelation}) : super(tableName: 'check_in') {
    reservationId = _i1.ColumnInt(
      'reservationId',
      this,
    );
    roomId = _i1.ColumnInt(
      'roomId',
      this,
    );
    checkInTime = _i1.ColumnDateTime(
      'checkInTime',
      this,
    );
    checkOutTime = _i1.ColumnDateTime(
      'checkOutTime',
      this,
    );
    status = _i1.ColumnString(
      'status',
      this,
    );
    actualGuests = _i1.ColumnInt(
      'actualGuests',
      this,
    );
    notes = _i1.ColumnString(
      'notes',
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

  /// 预订ID
  late final _i1.ColumnInt reservationId;

  /// 客房ID
  late final _i1.ColumnInt roomId;

  /// 入住时间
  late final _i1.ColumnDateTime checkInTime;

  /// 退房时间
  late final _i1.ColumnDateTime checkOutTime;

  /// 入住状态（checked_in: 已入住, checked_out: 已退房）
  late final _i1.ColumnString status;

  /// 实际入住人数
  late final _i1.ColumnInt actualGuests;

  /// 备注
  late final _i1.ColumnString notes;

  /// 创建时间
  late final _i1.ColumnDateTime createdAt;

  /// 更新时间
  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        reservationId,
        roomId,
        checkInTime,
        checkOutTime,
        status,
        actualGuests,
        notes,
        createdAt,
        updatedAt,
      ];
}

class CheckInInclude extends _i1.IncludeObject {
  CheckInInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => CheckIn.t;
}

class CheckInIncludeList extends _i1.IncludeList {
  CheckInIncludeList._({
    _i1.WhereExpressionBuilder<CheckInTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CheckIn.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => CheckIn.t;
}

class CheckInRepository {
  const CheckInRepository._();

  /// Returns a list of [CheckIn]s matching the given query parameters.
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
  Future<List<CheckIn>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CheckInTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CheckInTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CheckInTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<CheckIn>(
      where: where?.call(CheckIn.t),
      orderBy: orderBy?.call(CheckIn.t),
      orderByList: orderByList?.call(CheckIn.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [CheckIn] matching the given query parameters.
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
  Future<CheckIn?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CheckInTable>? where,
    int? offset,
    _i1.OrderByBuilder<CheckInTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CheckInTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<CheckIn>(
      where: where?.call(CheckIn.t),
      orderBy: orderBy?.call(CheckIn.t),
      orderByList: orderByList?.call(CheckIn.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [CheckIn] by its [id] or null if no such row exists.
  Future<CheckIn?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<CheckIn>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [CheckIn]s in the list and returns the inserted rows.
  ///
  /// The returned [CheckIn]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<CheckIn>> insert(
    _i1.Session session,
    List<CheckIn> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<CheckIn>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [CheckIn] and returns the inserted row.
  ///
  /// The returned [CheckIn] will have its `id` field set.
  Future<CheckIn> insertRow(
    _i1.Session session,
    CheckIn row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<CheckIn>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [CheckIn]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<CheckIn>> update(
    _i1.Session session,
    List<CheckIn> rows, {
    _i1.ColumnSelections<CheckInTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<CheckIn>(
      rows,
      columns: columns?.call(CheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CheckIn]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CheckIn> updateRow(
    _i1.Session session,
    CheckIn row, {
    _i1.ColumnSelections<CheckInTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<CheckIn>(
      row,
      columns: columns?.call(CheckIn.t),
      transaction: transaction,
    );
  }

  /// Deletes all [CheckIn]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CheckIn>> delete(
    _i1.Session session,
    List<CheckIn> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<CheckIn>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CheckIn].
  Future<CheckIn> deleteRow(
    _i1.Session session,
    CheckIn row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CheckIn>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CheckIn>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<CheckInTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CheckIn>(
      where: where(CheckIn.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<CheckInTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<CheckIn>(
      where: where?.call(CheckIn.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
