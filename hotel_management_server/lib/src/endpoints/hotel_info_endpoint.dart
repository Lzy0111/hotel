import '../generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

class HotelInfoEndpoint extends Endpoint {
  Future<HotelInfo> getHotelInfo(Session session) async {
    final info = await HotelInfo.db.findFirstRow(session);
    if (info == null) {
      return HotelInfo(
        name: '欢迎使用酒店管理系统',
        description: '这是一个功能完善的酒店管理系统',
        address: '待设置',
        phone: '待设置',
        email: null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    }
    return info;
  }

  Future<HotelInfo> updateHotelInfo(
    Session session,
    String name,
    String description,
    String address,
    String phone,
    String? email,
  ) async {
    var info = await HotelInfo.db.findFirstRow(session);
    
    if (info == null) {
      info = HotelInfo(
        name: name,
        description: description,
        address: address,
        phone: phone,
        email: email,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      return await HotelInfo.db.insertRow(session, info);
    } else {
      info.name = name;
      info.description = description;
      info.address = address;
      info.phone = phone;
      info.email = email;
      info.updatedAt = DateTime.now();
      return await HotelInfo.db.updateRow(session, info);
    }
  }
}

