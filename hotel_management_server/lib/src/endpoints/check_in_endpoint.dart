import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

class CheckInEndpoint extends Endpoint {
  Future<CheckIn> createCheckIn(
    Session session,
    int reservationId,
    int actualGuests,
    String? notes,
  ) async {
    final reservation = await Reservation.db.findById(session, reservationId);
    if (reservation == null) {
      throw Exception('预订不存在');
    }

    if (reservation.status != 'confirmed') {
      throw Exception('只能为已确认的预订办理入住');
    }

    final existingCheckIn = await CheckIn.db.findFirstRow(
      session,
      where: (c) => c.reservationId.equals(reservationId) &
          c.status.equals('checked_in'),
    );

    if (existingCheckIn != null) {
      throw Exception('该预订已办理入住');
    }

    final room = await Room.db.findById(session, reservation.roomId);
    if (room == null) {
      throw Exception('客房不存在');
    }

    room.status = 'occupied';
    await Room.db.updateRow(session, room);

    reservation.status = 'completed';
    await Reservation.db.updateRow(session, reservation);

    final checkIn = CheckIn(
      reservationId: reservationId,
      roomId: reservation.roomId,
      checkInTime: DateTime.now(),
      status: 'checked_in',
      actualGuests: actualGuests,
      notes: notes,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    return await CheckIn.db.insertRow(session, checkIn);
  }

  Future<CheckIn> checkOut(
    Session session,
    int checkInId,
  ) async {
    final checkIn = await CheckIn.db.findById(session, checkInId);
    if (checkIn == null) {
      throw Exception('入住记录不存在');
    }

    if (checkIn.status == 'checked_out') {
      throw Exception('该记录已办理退房');
    }

    checkIn.status = 'checked_out';
    checkIn.checkOutTime = DateTime.now();
    checkIn.updatedAt = DateTime.now();

    final room = await Room.db.findById(session, checkIn.roomId);
    if (room != null) {
      room.status = 'available';
      await Room.db.updateRow(session, room);
    }

    return await CheckIn.db.updateRow(session, checkIn);
  }

  Future<List<CheckIn>> getAllCheckIns(Session session) async {
    return await CheckIn.db.find(session);
  }

  Future<CheckIn?> getCheckInById(Session session, int id) async {
    return await CheckIn.db.findById(session, id);
  }

  Future<CheckIn?> getCheckInByReservationId(
    Session session,
    int reservationId,
  ) async {
    return await CheckIn.db.findFirstRow(
      session,
      where: (c) => c.reservationId.equals(reservationId),
    );
  }

  Future<List<CheckIn>> getActiveCheckIns(Session session) async {
    return await CheckIn.db.find(
      session,
      where: (c) => c.status.equals('checked_in'),
    );
  }

  Future<CheckIn> updateCheckIn(
    Session session,
    int id,
    int? actualGuests,
    String? notes,
  ) async {
    final checkIn = await CheckIn.db.findById(session, id);
    if (checkIn == null) {
      throw Exception('入住记录不存在');
    }

    if (checkIn.status == 'checked_out') {
      throw Exception('无法修改已退房的记录');
    }

    if (actualGuests != null) checkIn.actualGuests = actualGuests;
    if (notes != null) checkIn.notes = notes;
    checkIn.updatedAt = DateTime.now();

    return await CheckIn.db.updateRow(session, checkIn);
  }
}

