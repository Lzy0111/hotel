import 'package:hotel_management_client/hotel_management_client.dart';

import '../../main.dart';

class CheckInRepository {
  Future<List<CheckIn>> getAllCheckIns() async {
    try {
      return await client.checkIn.getAllCheckIns();
    } catch (e) {
      throw Exception('获取入住记录失败: $e');
    }
  }

  Future<CheckIn> checkOut(int checkInId) async {
    try {
      return await client.checkIn.checkOut(checkInId);
    } catch (e) {
      throw Exception('办理退房失败: $e');
    }
  }
}

