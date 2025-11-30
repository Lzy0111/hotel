import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

class RoomEndpoint extends Endpoint {
  Future<RoomType> createRoomType(
    Session session,
    String name,
    double price,
    int maxOccupancy,
    String? description,
    double? area,
    String? facilities,
  ) async {
    final roomType = RoomType(
      name: name,
      description: description,
      price: price,
      maxOccupancy: maxOccupancy,
      area: area,
      facilities: facilities,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return await RoomType.db.insertRow(session, roomType);
  }

  Future<List<RoomType>> getAllRoomTypes(Session session) async {
    return await RoomType.db.find(session);
  }

  Future<RoomType?> getRoomTypeById(Session session, int id) async {
    return await RoomType.db.findById(session, id);
  }

  Future<RoomType> updateRoomType(
    Session session,
    int id,
    String? name,
    double? price,
    int? maxOccupancy,
    String? description,
    double? area,
    String? facilities,
  ) async {
    final roomType = await RoomType.db.findById(session, id);
    if (roomType == null) {
      throw Exception('客房类型不存在');
    }

    if (name != null) roomType.name = name;
    if (price != null) roomType.price = price;
    if (maxOccupancy != null) roomType.maxOccupancy = maxOccupancy;
    if (description != null) roomType.description = description;
    if (area != null) roomType.area = area;
    if (facilities != null) roomType.facilities = facilities;
    roomType.updatedAt = DateTime.now();

    return await RoomType.db.updateRow(session, roomType);
  }

  Future<bool> deleteRoomType(Session session, int id) async {
    final rooms = await Room.db.find(
      session,
      where: (r) => r.roomTypeId.equals(id),
    );

    if (rooms.isNotEmpty) {
      throw Exception('该客房类型正在被使用，无法删除');
    }

    final roomType = await RoomType.db.findById(session, id);
    if (roomType == null) {
      return false;
    }
    await RoomType.db.deleteRow(session, roomType);
    return true;
  }

  Future<Room> createRoom(
    Session session,
    String roomNumber,
    int roomTypeId,
    String status,
    int? floor,
    String? description,
  ) async {
    final existingRoom = await Room.db.findFirstRow(
      session,
      where: (r) => r.roomNumber.equals(roomNumber),
    );

    if (existingRoom != null) {
      throw Exception('房间号已存在');
    }

    final roomType = await RoomType.db.findById(session, roomTypeId);
    if (roomType == null) {
      throw Exception('客房类型不存在');
    }

    final room = Room(
      roomNumber: roomNumber,
      roomTypeId: roomTypeId,
      status: status,
      floor: floor,
      description: description,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return await Room.db.insertRow(session, room);
  }

  Future<List<Room>> getAllRooms(Session session) async {
    return await Room.db.find(session);
  }

  Future<Room?> getRoomById(Session session, int id) async {
    return await Room.db.findById(session, id);
  }

  Future<List<Room>> getRoomsByStatus(Session session, String status) async {
    return await Room.db.find(
      session,
      where: (r) => r.status.equals(status),
    );
  }

  Future<Room> updateRoom(
    Session session,
    int id,
    String? roomNumber,
    int? roomTypeId,
    String? status,
    int? floor,
    String? description,
  ) async {
    final room = await Room.db.findById(session, id);
    if (room == null) {
      throw Exception('客房不存在');
    }

    if (roomNumber != null) {
      final existingRoom = await Room.db.findFirstRow(
        session,
        where: (r) => r.roomNumber.equals(roomNumber) & r.id.notEquals(id),
      );

      if (existingRoom != null) {
        throw Exception('房间号已被使用');
      }

      room.roomNumber = roomNumber;
    }

    if (roomTypeId != null) {
      final roomType = await RoomType.db.findById(session, roomTypeId);
      if (roomType == null) {
        throw Exception('客房类型不存在');
      }
      room.roomTypeId = roomTypeId;
    }

    if (status != null) room.status = status;
    if (floor != null) room.floor = floor;
    if (description != null) room.description = description;
    room.updatedAt = DateTime.now();

    return await Room.db.updateRow(session, room);
  }

  Future<bool> deleteRoom(Session session, int id) async {
    final reservations = await Reservation.db.find(
      session,
      where: (r) => r.roomId.equals(id),
    );

    if (reservations.isNotEmpty) {
      throw Exception('该客房有预订记录，无法删除');
    }

    final room = await Room.db.findById(session, id);
    if (room == null) {
      return false;
    }
    await Room.db.deleteRow(session, room);
    return true;
  }

  Future<List<Room>> getAvailableRooms(
    Session session,
    DateTime checkInDate,
    DateTime checkOutDate,
  ) async {
    final availableRooms = await Room.db.find(
      session,
      where: (r) => r.status.equals('available'),
    );

    final allReservations = await Reservation.db.find(
      session,
      where: (r) => r.status.inSet({'pending', 'confirmed'}),
    );

    final reservedRooms = allReservations.where((r) {
      return (r.checkInDate.isBefore(checkOutDate) &&
          r.checkOutDate.isAfter(checkInDate));
    }).toList();

    final reservedRoomIds = reservedRooms.map((r) => r.roomId).toSet();

    return availableRooms
        .where((room) => !reservedRoomIds.contains(room.id))
        .toList();
  }
}

