import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

class ReservationEndpoint extends Endpoint {
  Future<Reservation> createReservation(
    Session session,
    int roomId,
    DateTime checkInDate,
    DateTime checkOutDate,
    String guestName,
    String guestPhone,
    int? userId,
    String? notes,
  ) async {
    final room = await Room.db.findById(session, roomId);
    if (room == null) {
      throw Exception('客房不存在');
    }

    if (checkInDate.isAfter(checkOutDate) || checkInDate.isBefore(DateTime.now())) {
      throw Exception('日期无效');
    }

    final allReservations = await Reservation.db.find(
      session,
      where: (r) =>
          r.roomId.equals(roomId) &
          r.status.inSet({'pending', 'confirmed'}),
    );

    final conflictingReservations = allReservations.where((r) {
      return (r.checkInDate.isBefore(checkOutDate) &&
          r.checkOutDate.isAfter(checkInDate));
    }).toList();

    if (conflictingReservations.isNotEmpty) {
      throw Exception('该日期范围内客房已被预订');
    }

    final roomType = await RoomType.db.findById(session, room.roomTypeId);
    if (roomType == null) {
      throw Exception('客房类型不存在');
    }

    final days = checkOutDate.difference(checkInDate).inDays;
    final totalPrice = roomType.price * days;

    final reservation = Reservation(
      userId: userId,
      roomId: roomId,
      checkInDate: checkInDate,
      checkOutDate: checkOutDate,
      status: 'pending',
      guestName: guestName,
      guestPhone: guestPhone,
      notes: notes,
      totalPrice: totalPrice,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return await Reservation.db.insertRow(session, reservation);
  }

  Future<List<Reservation>> getAllReservations(Session session) async {
    return await Reservation.db.find(session);
  }

  Future<List<Reservation>> getReservationsByUserId(
    Session session,
    int userId,
  ) async {
    return await Reservation.db.find(
      session,
      where: (r) => r.userId.equals(userId),
    );
  }

  Future<Reservation?> getReservationById(
    Session session,
    int id,
  ) async {
    return await Reservation.db.findById(session, id);
  }

  Future<Reservation> confirmReservation(
    Session session,
    int id,
  ) async {
    final reservation = await Reservation.db.findById(session, id);
    if (reservation == null) {
      throw Exception('预订不存在');
    }

    if (reservation.status != 'pending') {
      throw Exception('只能确认待确认的预订');
    }

    reservation.status = 'confirmed';
    reservation.updatedAt = DateTime.now();

    return await Reservation.db.updateRow(session, reservation);
  }

  Future<Reservation> cancelReservation(
    Session session,
    int id,
  ) async {
    final reservation = await Reservation.db.findById(session, id);
    if (reservation == null) {
      throw Exception('预订不存在');
    }

    if (reservation.status == 'cancelled' || reservation.status == 'completed') {
      throw Exception('该预订无法取消');
    }

    reservation.status = 'cancelled';
    reservation.updatedAt = DateTime.now();

    return await Reservation.db.updateRow(session, reservation);
  }

  Future<Reservation> updateReservation(
    Session session,
    int id,
    DateTime? checkInDate,
    DateTime? checkOutDate,
    String? guestName,
    String? guestPhone,
    String? notes,
  ) async {
    final reservation = await Reservation.db.findById(session, id);
    if (reservation == null) {
      throw Exception('预订不存在');
    }

    if (reservation.status == 'cancelled' || reservation.status == 'completed') {
      throw Exception('无法修改已取消或已完成的预订');
    }

    DateTime finalCheckInDate = checkInDate ?? reservation.checkInDate;
    DateTime finalCheckOutDate = checkOutDate ?? reservation.checkOutDate;

    if (checkInDate != null || checkOutDate != null) {
      final allReservations = await Reservation.db.find(
        session,
        where: (r) =>
            r.roomId.equals(reservation.roomId) &
            r.id.notEquals(id) &
            r.status.inSet({'pending', 'confirmed'}),
      );

      final conflictingReservations = allReservations.where((r) {
        return (r.checkInDate.isBefore(finalCheckOutDate) &&
            r.checkOutDate.isAfter(finalCheckInDate));
      }).toList();

      if (conflictingReservations.isNotEmpty) {
        throw Exception('该日期范围内客房已被预订');
      }

      final room = await Room.db.findById(session, reservation.roomId);
      if (room != null) {
        final roomType = await RoomType.db.findById(session, room.roomTypeId);
        if (roomType != null) {
          final days = finalCheckOutDate.difference(finalCheckInDate).inDays;
          reservation.totalPrice = roomType.price * days;
        }
      }
    }

    if (checkInDate != null) reservation.checkInDate = checkInDate;
    if (checkOutDate != null) reservation.checkOutDate = checkOutDate;
    if (guestName != null) reservation.guestName = guestName;
    if (guestPhone != null) reservation.guestPhone = guestPhone;
    if (notes != null) reservation.notes = notes;
    reservation.updatedAt = DateTime.now();

    return await Reservation.db.updateRow(session, reservation);
  }

  Future<bool> deleteReservation(Session session, int id) async {
    final reservation = await Reservation.db.findById(session, id);
    if (reservation == null) {
      return false;
    }
    await Reservation.db.deleteRow(session, reservation);
    return true;
  }
}

