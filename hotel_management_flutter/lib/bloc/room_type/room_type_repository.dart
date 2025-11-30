import 'package:hotel_management_client/hotel_management_client.dart';

import '../../main.dart';

class RoomTypeRepository {
  Future<List<RoomType>> getAllRoomTypes() async {
    try {
      return await client.room.getAllRoomTypes();
    } catch (e) {
      throw Exception('获取房间类型列表失败: $e');
    }
  }

  Future<RoomType?> getRoomTypeById(int id) async {
    try {
      return await client.room.getRoomTypeById(id);
    } catch (e) {
      throw Exception('获取房间类型信息失败: $e');
    }
  }

  Future<RoomType> createRoomType({
    required String name,
    required double price,
    required int maxOccupancy,
    String? description,
    double? area,
    String? facilities,
  }) async {
    try {
      return await client.room.createRoomType(
        name,
        price,
        maxOccupancy,
        description,
        area,
        facilities,
      );
    } catch (e) {
      throw Exception('创建房间类型失败: $e');
    }
  }

  Future<RoomType> updateRoomType({
    required int id,
    String? name,
    double? price,
    int? maxOccupancy,
    String? description,
    double? area,
    String? facilities,
  }) async {
    try {
      return await client.room.updateRoomType(
        id,
        name,
        price,
        maxOccupancy,
        description,
        area,
        facilities,
      );
    } catch (e) {
      throw Exception('更新房间类型失败: $e');
    }
  }

  Future<bool> deleteRoomType(int id) async {
    try {
      return await client.room.deleteRoomType(id);
    } catch (e) {
      throw Exception('删除房间类型失败: $e');
    }
  }
}

