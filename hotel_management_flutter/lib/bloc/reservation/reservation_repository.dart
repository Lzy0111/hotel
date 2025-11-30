import 'package:hotel_management_client/hotel_management_client.dart';

import '../../main.dart';
import '../../utils/auth_service.dart';

class ReservationRepository {
  Future<List<Reservation>> getAllReservations() async {
    try {
      return await client.reservation.getAllReservations();
    } catch (e) {
      throw Exception('获取预订列表失败: $e');
    }
  }

  Future<List<Reservation>> getReservationsByUserId(int userId) async {
    try {
      return await client.reservation.getReservationsByUserId(userId);
    } catch (e) {
      throw Exception('获取用户预订列表失败: $e');
    }
  }

  Future<List<Reservation>> getMyReservations() async {
    try {
      final userId = await AuthService.getUserId();
      if (userId == null) {
        throw Exception('用户未登录');
      }
      return await client.reservation.getReservationsByUserId(userId);
    } catch (e) {
      throw Exception('获取我的预订列表失败: $e');
    }
  }

  Future<Reservation?> getReservationById(int id) async {
    try {
      return await client.reservation.getReservationById(id);
    } catch (e) {
      throw Exception('获取预订信息失败: $e');
    }
  }

  Future<Reservation> createReservation({
    required int roomId,
    required DateTime checkInDate,
    required DateTime checkOutDate,
    required String guestName,
    required String guestPhone,
    int? userId,
    String? notes,
  }) async {
    try {
      return await client.reservation.createReservation(
        roomId,
        checkInDate,
        checkOutDate,
        guestName,
        guestPhone,
        userId,
        notes,
      );
    } catch (e) {
      throw Exception('创建预订失败: $e');
    }
  }

  Future<Reservation> confirmReservation(int id) async {
    try {
      return await client.reservation.confirmReservation(id);
    } catch (e) {
      throw Exception('确认预订失败: $e');
    }
  }

  Future<Reservation> cancelReservation(int id) async {
    try {
      return await client.reservation.cancelReservation(id);
    } catch (e) {
      throw Exception('取消预订失败: $e');
    }
  }

  Future<Reservation> updateReservation({
    required int id,
    DateTime? checkInDate,
    DateTime? checkOutDate,
    String? guestName,
    String? guestPhone,
    String? notes,
  }) async {
    try {
      return await client.reservation.updateReservation(
        id,
        checkInDate,
        checkOutDate,
        guestName,
        guestPhone,
        notes,
      );
    } catch (e) {
      throw Exception('更新预订失败: $e');
    }
  }

  Future<bool> deleteReservation(int id) async {
    try {
      return await client.reservation.deleteReservation(id);
    } catch (e) {
      throw Exception('删除预订失败: $e');
    }
  }
}

