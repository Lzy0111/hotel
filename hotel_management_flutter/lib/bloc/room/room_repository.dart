import 'package:hotel_management_client/hotel_management_client.dart';

import '../../main.dart';

class RoomRepository {
  Future<Room> createRoom({
    required String roomNumber,
    required int roomTypeId,
    required String status,
    int? floor,
    String? description,
  }) async {
    try {
      return await client.room.createRoom(
        roomNumber,
        roomTypeId,
        status,
        floor,
        description,
      );
    } catch (e) {
      throw Exception('创建房间失败: $e');
    }
  }

  Future<bool> deleteRoom(int id) async {
    try {
      return await client.room.deleteRoom(id);
    } catch (e) {
      throw Exception('删除房间失败: $e');
    }
  }

  Future<List<Room>> getAllRooms() async {
    try {
      return await client.room.getAllRooms();
    } catch (e) {
      throw Exception('获取房间列表失败: $e');
    }
  }

  Future<List<Room>> getAvailableRooms(
    DateTime checkInDate,
    DateTime checkOutDate,
  ) async {
    try {
      return await client.room.getAvailableRooms(checkInDate, checkOutDate);
    } catch (e) {
      throw Exception('获取可用房间失败: $e');
    }
  }

  Future<Room?> getRoomById(int id) async {
    try {
      return await client.room.getRoomById(id);
    } catch (e) {
      throw Exception('获取房间信息失败: $e');
    }
  }

  Future<List<Room>> getRoomsByStatus(String status) async {
    try {
      return await client.room.getRoomsByStatus(status);
    } catch (e) {
      throw Exception('根据状态获取房间失败: $e');
    }
  }

  Future<Room> updateRoom({
    required int id,
    String? roomNumber,
    int? roomTypeId,
    String? status,
    int? floor,
    String? description,
  }) async {
    try {
      return await client.room.updateRoom(
        id,
        roomNumber,
        roomTypeId,
        status,
        floor,
        description,
      );
    } catch (e) {
      throw Exception('更新房间信息失败: $e');
    }
  }
}
