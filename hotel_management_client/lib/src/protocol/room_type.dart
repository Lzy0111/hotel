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

abstract class RoomType implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
