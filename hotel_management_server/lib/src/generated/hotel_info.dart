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

abstract class HotelInfo
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = HotelInfoTable();

  static const db = HotelInfoRepository._();

  @override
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

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static HotelInfoInclude include() {
    return HotelInfoInclude._();
  }

  static HotelInfoIncludeList includeList({
    _i1.WhereExpressionBuilder<HotelInfoTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<HotelInfoTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<HotelInfoTable>? orderByList,
    HotelInfoInclude? include,
  }) {
    return HotelInfoIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HotelInfo.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(HotelInfo.t),
      include: include,
    );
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

class HotelInfoTable extends _i1.Table<int?> {
  HotelInfoTable({super.tableRelation}) : super(tableName: 'hotel_info') {
    name = _i1.ColumnString(
      'name',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    address = _i1.ColumnString(
      'address',
      this,
    );
    phone = _i1.ColumnString(
      'phone',
      this,
    );
    email = _i1.ColumnString(
      'email',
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

  /// 酒店名称
  late final _i1.ColumnString name;

  /// 酒店简介
  late final _i1.ColumnString description;

  /// 地址
  late final _i1.ColumnString address;

  /// 联系电话
  late final _i1.ColumnString phone;

  /// 邮箱
  late final _i1.ColumnString email;

  /// 创建时间
  late final _i1.ColumnDateTime createdAt;

  /// 更新时间
  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        name,
        description,
        address,
        phone,
        email,
        createdAt,
        updatedAt,
      ];
}

class HotelInfoInclude extends _i1.IncludeObject {
  HotelInfoInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => HotelInfo.t;
}

class HotelInfoIncludeList extends _i1.IncludeList {
  HotelInfoIncludeList._({
    _i1.WhereExpressionBuilder<HotelInfoTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HotelInfo.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => HotelInfo.t;
}

class HotelInfoRepository {
  const HotelInfoRepository._();

  /// Returns a list of [HotelInfo]s matching the given query parameters.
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
  Future<List<HotelInfo>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<HotelInfoTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<HotelInfoTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<HotelInfoTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<HotelInfo>(
      where: where?.call(HotelInfo.t),
      orderBy: orderBy?.call(HotelInfo.t),
      orderByList: orderByList?.call(HotelInfo.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [HotelInfo] matching the given query parameters.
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
  Future<HotelInfo?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<HotelInfoTable>? where,
    int? offset,
    _i1.OrderByBuilder<HotelInfoTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<HotelInfoTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<HotelInfo>(
      where: where?.call(HotelInfo.t),
      orderBy: orderBy?.call(HotelInfo.t),
      orderByList: orderByList?.call(HotelInfo.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [HotelInfo] by its [id] or null if no such row exists.
  Future<HotelInfo?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<HotelInfo>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [HotelInfo]s in the list and returns the inserted rows.
  ///
  /// The returned [HotelInfo]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<HotelInfo>> insert(
    _i1.Session session,
    List<HotelInfo> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<HotelInfo>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [HotelInfo] and returns the inserted row.
  ///
  /// The returned [HotelInfo] will have its `id` field set.
  Future<HotelInfo> insertRow(
    _i1.Session session,
    HotelInfo row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<HotelInfo>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [HotelInfo]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<HotelInfo>> update(
    _i1.Session session,
    List<HotelInfo> rows, {
    _i1.ColumnSelections<HotelInfoTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<HotelInfo>(
      rows,
      columns: columns?.call(HotelInfo.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HotelInfo]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HotelInfo> updateRow(
    _i1.Session session,
    HotelInfo row, {
    _i1.ColumnSelections<HotelInfoTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<HotelInfo>(
      row,
      columns: columns?.call(HotelInfo.t),
      transaction: transaction,
    );
  }

  /// Deletes all [HotelInfo]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<HotelInfo>> delete(
    _i1.Session session,
    List<HotelInfo> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<HotelInfo>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [HotelInfo].
  Future<HotelInfo> deleteRow(
    _i1.Session session,
    HotelInfo row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HotelInfo>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<HotelInfo>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<HotelInfoTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<HotelInfo>(
      where: where(HotelInfo.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<HotelInfoTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<HotelInfo>(
      where: where?.call(HotelInfo.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
