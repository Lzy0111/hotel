import 'package:hotel_management_client/hotel_management_client.dart';

import '../../main.dart';

class HotelInfoRepository {
  Future<HotelInfo> getHotelInfo() async {
    try {
      return await client.hotelInfo.getHotelInfo();
    } catch (e) {
      throw Exception('获取酒店信息失败: $e');
    }
  }

  Future<HotelInfo> updateHotelInfo({
    required String name,
    required String description,
    required String address,
    required String phone,
    String? email,
  }) async {
    try {
      return await client.hotelInfo.updateHotelInfo(
        name,
        description,
        address,
        phone,
        email,
      );
    } catch (e) {
      throw Exception('更新酒店信息失败: $e');
    }
  }
}

