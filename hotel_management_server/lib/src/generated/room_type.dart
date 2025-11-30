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

abstract class RoomType
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RoomType._({
    this.id,
    required this.name,
    this.description,
    required this.price,
    required this.maxOccupancy,
    this.area,
    this.facilities,
    required this.createdAt,
    required this.updatedAt,
  });

  factory RoomType({
    int? id,
    required String name,
    String? description,
    required double price,
    required int maxOccupancy,
    double? area,
    String? facilities,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _RoomTypeImpl;

  factory RoomType.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomType(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      price: (jsonSerialization['price'] as num).toDouble(),
      maxOccupancy: jsonSerialization['maxOccupancy'] as int,
      area: (jsonSerialization['area'] as num?)?.toDouble(),
      facilities: jsonSerialization['facilities'] as String?,
      createdAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt:
          _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = RoomTypeTable();

  static const db = RoomTypeRepository._();

  @override
  int? id;

  /// 类型名称（如：标准间、豪华间、套房等）
  String name;

  /// 描述
  String? description;

  /// 价格（每晚）
  double price;

  /// 最大入住人数
  int maxOccupancy;

  /// 房间面积（平方米）
  double? area;

  /// 设施描述
  String? facilities;

  /// 创建时间
  DateTime createdAt;

  /// 更新时间
  DateTime updatedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoomType]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoomType copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    int? maxOccupancy,
    double? area,
    String? facilities,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'price': price,
      'maxOccupancy': maxOccupancy,
      if (area != null) 'area': area,
      if (facilities != null) 'facilities': facilities,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      'price': price,
      'maxOccupancy': maxOccupancy,
      if (area != null) 'area': area,
      if (facilities != null) 'facilities': facilities,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static RoomTypeInclude include() {
    return RoomTypeInclude._();
  }

  static RoomTypeIncludeList includeList({
    _i1.WhereExpressionBuilder<RoomTypeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomTypeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomTypeTable>? orderByList,
    RoomTypeInclude? include,
  }) {
    return RoomTypeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomType.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RoomType.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomTypeImpl extends RoomType {
  _RoomTypeImpl({
    int? id,
    required String name,
    String? description,
    required double price,
    required int maxOccupancy,
    double? area,
    String? facilities,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
          id: id,
          name: name,
          description: description,
          price: price,
          maxOccupancy: maxOccupancy,
          area: area,
          facilities: facilities,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  /// Returns a shallow copy of this [RoomType]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoomType copyWith({
    Object? id = _Undefined,
    String? name,
    Object? description = _Undefined,
    double? price,
    int? maxOccupancy,
    Object? area = _Undefined,
    Object? facilities = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RoomType(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      price: price ?? this.price,
      maxOccupancy: maxOccupancy ?? this.maxOccupancy,
      area: area is double? ? area : this.area,
      facilities: facilities is String? ? facilities : this.facilities,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class RoomTypeTable extends _i1.Table<int?> {
  RoomTypeTable({super.tableRelation}) : super(tableName: 'room_type') {
    name = _i1.ColumnString(
      'name',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    price = _i1.ColumnDouble(
      'price',
      this,
    );
    maxOccupancy = _i1.ColumnInt(
      'maxOccupancy',
      this,
    );
    area = _i1.ColumnDouble(
      'area',
      this,
    );
    facilities = _i1.ColumnString(
      'facilities',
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

  /// 类型名称（如：标准间、豪华间、套房等）
  late final _i1.ColumnString name;

  /// 描述
  late final _i1.ColumnString description;

  /// 价格（每晚）
  late final _i1.ColumnDouble price;

  /// 最大入住人数
  late final _i1.ColumnInt maxOccupancy;

  /// 房间面积（平方米）
  late final _i1.ColumnDouble area;

  /// 设施描述
  late final _i1.ColumnString facilities;

  /// 创建时间
  late final _i1.ColumnDateTime createdAt;

  /// 更新时间
  late final _i1.ColumnDateTime updatedAt;

  @override
  List<_i1.Column> get columns => [
        id,
        name,
        description,
        price,
        maxOccupancy,
        area,
        facilities,
        createdAt,
        updatedAt,
      ];
}

class RoomTypeInclude extends _i1.IncludeObject {
  RoomTypeInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => RoomType.t;
}

class RoomTypeIncludeList extends _i1.IncludeList {
  RoomTypeIncludeList._({
    _i1.WhereExpressionBuilder<RoomTypeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoomType.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RoomType.t;
}

class RoomTypeRepository {
  const RoomTypeRepository._();

  /// Returns a list of [RoomType]s matching the given query parameters.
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
  Future<List<RoomType>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RoomTypeTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomTypeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomTypeTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<RoomType>(
      where: where?.call(RoomType.t),
      orderBy: orderBy?.call(RoomType.t),
      orderByList: orderByList?.call(RoomType.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [RoomType] matching the given query parameters.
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
  Future<RoomType?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RoomTypeTable>? where,
    int? offset,
    _i1.OrderByBuilder<RoomTypeTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomTypeTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<RoomType>(
      where: where?.call(RoomType.t),
      orderBy: orderBy?.call(RoomType.t),
      orderByList: orderByList?.call(RoomType.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [RoomType] by its [id] or null if no such row exists.
  Future<RoomType?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<RoomType>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [RoomType]s in the list and returns the inserted rows.
  ///
  /// The returned [RoomType]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<RoomType>> insert(
    _i1.Session session,
    List<RoomType> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<RoomType>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [RoomType] and returns the inserted row.
  ///
  /// The returned [RoomType] will have its `id` field set.
  Future<RoomType> insertRow(
    _i1.Session session,
    RoomType row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoomType>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RoomType]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RoomType>> update(
    _i1.Session session,
    List<RoomType> rows, {
    _i1.ColumnSelections<RoomTypeTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RoomType>(
      rows,
      columns: columns?.call(RoomType.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoomType]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoomType> updateRow(
    _i1.Session session,
    RoomType row, {
    _i1.ColumnSelections<RoomTypeTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoomType>(
      row,
      columns: columns?.call(RoomType.t),
      transaction: transaction,
    );
  }

  /// Deletes all [RoomType]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RoomType>> delete(
    _i1.Session session,
    List<RoomType> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RoomType>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RoomType].
  Future<RoomType> deleteRow(
    _i1.Session session,
    RoomType row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoomType>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RoomType>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<RoomTypeTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RoomType>(
      where: where(RoomType.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<RoomTypeTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RoomType>(
      where: where?.call(RoomType.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
