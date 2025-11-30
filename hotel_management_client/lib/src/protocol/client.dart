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
import 'dart:async' as _i2;
import 'package:hotel_management_client/src/protocol/admin.dart' as _i3;
import 'package:hotel_management_client/src/protocol/auth_result.dart' as _i4;
import 'package:hotel_management_client/src/protocol/check_in.dart' as _i5;
import 'package:hotel_management_client/src/protocol/employee.dart' as _i6;
import 'package:hotel_management_client/src/protocol/hotel_info.dart' as _i7;
import 'package:hotel_management_client/src/protocol/reservation.dart' as _i8;
import 'package:hotel_management_client/src/protocol/room_type.dart' as _i9;
import 'package:hotel_management_client/src/protocol/room.dart' as _i10;
import 'package:hotel_management_client/src/protocol/user.dart' as _i11;
import 'package:hotel_management_client/src/protocol/greeting.dart' as _i12;
import 'protocol.dart' as _i13;

/// 管理员管理端点
/// {@category Endpoint}
class EndpointAdmin extends _i1.EndpointRef {
  EndpointAdmin(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'admin';

  /// 获取管理员信息
  _i2.Future<_i3.Admin?> getAdminById(int id) =>
      caller.callServerEndpoint<_i3.Admin?>(
        'admin',
        'getAdminById',
        {'id': id},
      );

  /// 获取所有管理员
  _i2.Future<List<_i3.Admin>> getAllAdmins() =>
      caller.callServerEndpoint<List<_i3.Admin>>(
        'admin',
        'getAllAdmins',
        {},
      );

  /// 根据用户名获取管理员
  _i2.Future<_i3.Admin?> getAdminByUsername(String username) =>
      caller.callServerEndpoint<_i3.Admin?>(
        'admin',
        'getAdminByUsername',
        {'username': username},
      );

  /// 更新管理员信息
  _i2.Future<_i3.Admin> updateAdmin(
    int id,
    String? realName,
    String? phone,
    String? email,
  ) =>
      caller.callServerEndpoint<_i3.Admin>(
        'admin',
        'updateAdmin',
        {
          'id': id,
          'realName': realName,
          'phone': phone,
          'email': email,
        },
      );

  /// 修改管理员密码
  _i2.Future<bool> changePassword(
    int id,
    String oldPassword,
    String newPassword,
  ) =>
      caller.callServerEndpoint<bool>(
        'admin',
        'changePassword',
        {
          'id': id,
          'oldPassword': oldPassword,
          'newPassword': newPassword,
        },
      );
}

/// 认证端点 - 处理登录和权限验证
/// {@category Endpoint}
class EndpointAuth extends _i1.EndpointRef {
  EndpointAuth(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// 用户登录
  _i2.Future<_i4.AuthResult> loginUser(
    String username,
    String password,
  ) =>
      caller.callServerEndpoint<_i4.AuthResult>(
        'auth',
        'loginUser',
        {
          'username': username,
          'password': password,
        },
      );

  /// 员工登录
  _i2.Future<_i4.AuthResult> loginEmployee(
    String username,
    String password,
  ) =>
      caller.callServerEndpoint<_i4.AuthResult>(
        'auth',
        'loginEmployee',
        {
          'username': username,
          'password': password,
        },
      );

  /// 管理员登录（从数据库读取管理员信息）
  _i2.Future<_i4.AuthResult> loginAdmin(
    String username,
    String password,
  ) =>
      caller.callServerEndpoint<_i4.AuthResult>(
        'auth',
        'loginAdmin',
        {
          'username': username,
          'password': password,
        },
      );
}

/// 入住管理端点
/// {@category Endpoint}
class EndpointCheckIn extends _i1.EndpointRef {
  EndpointCheckIn(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'checkIn';

  /// 办理入住
  _i2.Future<_i5.CheckIn> createCheckIn(
    int reservationId,
    int actualGuests,
    String? notes,
  ) =>
      caller.callServerEndpoint<_i5.CheckIn>(
        'checkIn',
        'createCheckIn',
        {
          'reservationId': reservationId,
          'actualGuests': actualGuests,
          'notes': notes,
        },
      );

  /// 办理退房
  _i2.Future<_i5.CheckIn> checkOut(int checkInId) =>
      caller.callServerEndpoint<_i5.CheckIn>(
        'checkIn',
        'checkOut',
        {'checkInId': checkInId},
      );

  /// 获取所有入住记录
  _i2.Future<List<_i5.CheckIn>> getAllCheckIns() =>
      caller.callServerEndpoint<List<_i5.CheckIn>>(
        'checkIn',
        'getAllCheckIns',
        {},
      );

  /// 根据ID获取入住记录
  _i2.Future<_i5.CheckIn?> getCheckInById(int id) =>
      caller.callServerEndpoint<_i5.CheckIn?>(
        'checkIn',
        'getCheckInById',
        {'id': id},
      );

  /// 根据预订ID获取入住记录
  _i2.Future<_i5.CheckIn?> getCheckInByReservationId(int reservationId) =>
      caller.callServerEndpoint<_i5.CheckIn?>(
        'checkIn',
        'getCheckInByReservationId',
        {'reservationId': reservationId},
      );

  /// 获取当前入住中的记录
  _i2.Future<List<_i5.CheckIn>> getActiveCheckIns() =>
      caller.callServerEndpoint<List<_i5.CheckIn>>(
        'checkIn',
        'getActiveCheckIns',
        {},
      );

  /// 更新入住记录
  _i2.Future<_i5.CheckIn> updateCheckIn(
    int id,
    int? actualGuests,
    String? notes,
  ) =>
      caller.callServerEndpoint<_i5.CheckIn>(
        'checkIn',
        'updateCheckIn',
        {
          'id': id,
          'actualGuests': actualGuests,
          'notes': notes,
        },
      );
}

/// 员工管理端点
/// {@category Endpoint}
class EndpointEmployee extends _i1.EndpointRef {
  EndpointEmployee(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'employee';

  /// 创建员工
  _i2.Future<_i6.Employee> createEmployee(
    String username,
    String password,
    String realName,
    String phone,
    String position,
    String? email,
  ) =>
      caller.callServerEndpoint<_i6.Employee>(
        'employee',
        'createEmployee',
        {
          'username': username,
          'password': password,
          'realName': realName,
          'phone': phone,
          'position': position,
          'email': email,
        },
      );

  /// 获取所有员工
  _i2.Future<List<_i6.Employee>> getAllEmployees() =>
      caller.callServerEndpoint<List<_i6.Employee>>(
        'employee',
        'getAllEmployees',
        {},
      );

  /// 根据ID获取员工
  _i2.Future<_i6.Employee?> getEmployeeById(int id) =>
      caller.callServerEndpoint<_i6.Employee?>(
        'employee',
        'getEmployeeById',
        {'id': id},
      );

  /// 更新员工信息
  _i2.Future<_i6.Employee> updateEmployee(
    int id,
    String? realName,
    String? phone,
    String? position,
    String? email,
  ) =>
      caller.callServerEndpoint<_i6.Employee>(
        'employee',
        'updateEmployee',
        {
          'id': id,
          'realName': realName,
          'phone': phone,
          'position': position,
          'email': email,
        },
      );

  /// 删除员工
  _i2.Future<bool> deleteEmployee(int id) => caller.callServerEndpoint<bool>(
        'employee',
        'deleteEmployee',
        {'id': id},
      );
}

/// 酒店简介管理端点
/// {@category Endpoint}
class EndpointHotelInfo extends _i1.EndpointRef {
  EndpointHotelInfo(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'hotelInfo';

  /// 获取酒店信息（如果不存在则返回默认值）
  _i2.Future<_i7.HotelInfo> getHotelInfo() =>
      caller.callServerEndpoint<_i7.HotelInfo>(
        'hotelInfo',
        'getHotelInfo',
        {},
      );

  /// 更新酒店信息
  _i2.Future<_i7.HotelInfo> updateHotelInfo(
    String name,
    String description,
    String address,
    String phone,
    String? email,
  ) =>
      caller.callServerEndpoint<_i7.HotelInfo>(
        'hotelInfo',
        'updateHotelInfo',
        {
          'name': name,
          'description': description,
          'address': address,
          'phone': phone,
          'email': email,
        },
      );
}

/// 预订管理端点
/// {@category Endpoint}
class EndpointReservation extends _i1.EndpointRef {
  EndpointReservation(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'reservation';

  /// 创建预订
  _i2.Future<_i8.Reservation> createReservation(
    int roomId,
    DateTime checkInDate,
    DateTime checkOutDate,
    String guestName,
    String guestPhone,
    int? userId,
    String? notes,
  ) =>
      caller.callServerEndpoint<_i8.Reservation>(
        'reservation',
        'createReservation',
        {
          'roomId': roomId,
          'checkInDate': checkInDate,
          'checkOutDate': checkOutDate,
          'guestName': guestName,
          'guestPhone': guestPhone,
          'userId': userId,
          'notes': notes,
        },
      );

  /// 获取所有预订
  _i2.Future<List<_i8.Reservation>> getAllReservations() =>
      caller.callServerEndpoint<List<_i8.Reservation>>(
        'reservation',
        'getAllReservations',
        {},
      );

  /// 根据用户ID获取预订
  _i2.Future<List<_i8.Reservation>> getReservationsByUserId(int userId) =>
      caller.callServerEndpoint<List<_i8.Reservation>>(
        'reservation',
        'getReservationsByUserId',
        {'userId': userId},
      );

  /// 根据ID获取预订
  _i2.Future<_i8.Reservation?> getReservationById(int id) =>
      caller.callServerEndpoint<_i8.Reservation?>(
        'reservation',
        'getReservationById',
        {'id': id},
      );

  /// 确认预订
  _i2.Future<_i8.Reservation> confirmReservation(int id) =>
      caller.callServerEndpoint<_i8.Reservation>(
        'reservation',
        'confirmReservation',
        {'id': id},
      );

  /// 取消预订
  _i2.Future<_i8.Reservation> cancelReservation(int id) =>
      caller.callServerEndpoint<_i8.Reservation>(
        'reservation',
        'cancelReservation',
        {'id': id},
      );

  /// 更新预订
  _i2.Future<_i8.Reservation> updateReservation(
    int id,
    DateTime? checkInDate,
    DateTime? checkOutDate,
    String? guestName,
    String? guestPhone,
    String? notes,
  ) =>
      caller.callServerEndpoint<_i8.Reservation>(
        'reservation',
        'updateReservation',
        {
          'id': id,
          'checkInDate': checkInDate,
          'checkOutDate': checkOutDate,
          'guestName': guestName,
          'guestPhone': guestPhone,
          'notes': notes,
        },
      );

  /// 删除预订
  _i2.Future<bool> deleteReservation(int id) => caller.callServerEndpoint<bool>(
        'reservation',
        'deleteReservation',
        {'id': id},
      );
}

/// 客房管理端点
/// {@category Endpoint}
class EndpointRoom extends _i1.EndpointRef {
  EndpointRoom(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'room';

  /// 创建客房类型
  _i2.Future<_i9.RoomType> createRoomType(
    String name,
    double price,
    int maxOccupancy,
    String? description,
    double? area,
    String? facilities,
  ) =>
      caller.callServerEndpoint<_i9.RoomType>(
        'room',
        'createRoomType',
        {
          'name': name,
          'price': price,
          'maxOccupancy': maxOccupancy,
          'description': description,
          'area': area,
          'facilities': facilities,
        },
      );

  /// 获取所有客房类型
  _i2.Future<List<_i9.RoomType>> getAllRoomTypes() =>
      caller.callServerEndpoint<List<_i9.RoomType>>(
        'room',
        'getAllRoomTypes',
        {},
      );

  /// 根据ID获取客房类型
  _i2.Future<_i9.RoomType?> getRoomTypeById(int id) =>
      caller.callServerEndpoint<_i9.RoomType?>(
        'room',
        'getRoomTypeById',
        {'id': id},
      );

  /// 更新客房类型
  _i2.Future<_i9.RoomType> updateRoomType(
    int id,
    String? name,
    double? price,
    int? maxOccupancy,
    String? description,
    double? area,
    String? facilities,
  ) =>
      caller.callServerEndpoint<_i9.RoomType>(
        'room',
        'updateRoomType',
        {
          'id': id,
          'name': name,
          'price': price,
          'maxOccupancy': maxOccupancy,
          'description': description,
          'area': area,
          'facilities': facilities,
        },
      );

  /// 删除客房类型
  _i2.Future<bool> deleteRoomType(int id) => caller.callServerEndpoint<bool>(
        'room',
        'deleteRoomType',
        {'id': id},
      );

  /// 创建客房
  _i2.Future<_i10.Room> createRoom(
    String roomNumber,
    int roomTypeId,
    String status,
    int? floor,
    String? description,
  ) =>
      caller.callServerEndpoint<_i10.Room>(
        'room',
        'createRoom',
        {
          'roomNumber': roomNumber,
          'roomTypeId': roomTypeId,
          'status': status,
          'floor': floor,
          'description': description,
        },
      );

  /// 获取所有客房
  _i2.Future<List<_i10.Room>> getAllRooms() =>
      caller.callServerEndpoint<List<_i10.Room>>(
        'room',
        'getAllRooms',
        {},
      );

  /// 根据ID获取客房
  _i2.Future<_i10.Room?> getRoomById(int id) =>
      caller.callServerEndpoint<_i10.Room?>(
        'room',
        'getRoomById',
        {'id': id},
      );

  /// 根据状态获取客房
  _i2.Future<List<_i10.Room>> getRoomsByStatus(String status) =>
      caller.callServerEndpoint<List<_i10.Room>>(
        'room',
        'getRoomsByStatus',
        {'status': status},
      );

  /// 更新客房信息
  _i2.Future<_i10.Room> updateRoom(
    int id,
    String? roomNumber,
    int? roomTypeId,
    String? status,
    int? floor,
    String? description,
  ) =>
      caller.callServerEndpoint<_i10.Room>(
        'room',
        'updateRoom',
        {
          'id': id,
          'roomNumber': roomNumber,
          'roomTypeId': roomTypeId,
          'status': status,
          'floor': floor,
          'description': description,
        },
      );

  /// 删除客房
  _i2.Future<bool> deleteRoom(int id) => caller.callServerEndpoint<bool>(
        'room',
        'deleteRoom',
        {'id': id},
      );

  /// 获取可用客房列表（用于预订）
  _i2.Future<List<_i10.Room>> getAvailableRooms(
    DateTime checkInDate,
    DateTime checkOutDate,
  ) =>
      caller.callServerEndpoint<List<_i10.Room>>(
        'room',
        'getAvailableRooms',
        {
          'checkInDate': checkInDate,
          'checkOutDate': checkOutDate,
        },
      );
}

/// 用户管理端点
/// {@category Endpoint}
class EndpointUser extends _i1.EndpointRef {
  EndpointUser(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'user';

  /// 注册新用户
  _i2.Future<_i11.User> registerUser(
    String username,
    String password,
    String realName,
    String phone,
    String? email,
  ) =>
      caller.callServerEndpoint<_i11.User>(
        'user',
        'registerUser',
        {
          'username': username,
          'password': password,
          'realName': realName,
          'phone': phone,
          'email': email,
        },
      );

  /// 获取所有用户
  _i2.Future<List<_i11.User>> getAllUsers() =>
      caller.callServerEndpoint<List<_i11.User>>(
        'user',
        'getAllUsers',
        {},
      );

  /// 根据ID获取用户
  _i2.Future<_i11.User?> getUserById(int id) =>
      caller.callServerEndpoint<_i11.User?>(
        'user',
        'getUserById',
        {'id': id},
      );

  /// 更新用户信息
  _i2.Future<_i11.User> updateUser(
    int id,
    String? realName,
    String? phone,
    String? email,
  ) =>
      caller.callServerEndpoint<_i11.User>(
        'user',
        'updateUser',
        {
          'id': id,
          'realName': realName,
          'phone': phone,
          'email': email,
        },
      );

  /// 删除用户
  _i2.Future<bool> deleteUser(int id) => caller.callServerEndpoint<bool>(
        'user',
        'deleteUser',
        {'id': id},
      );

  /// 修改密码
  _i2.Future<bool> changePassword(
    int id,
    String oldPassword,
    String newPassword,
  ) =>
      caller.callServerEndpoint<bool>(
        'user',
        'changePassword',
        {
          'id': id,
          'oldPassword': oldPassword,
          'newPassword': newPassword,
        },
      );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _i1.EndpointRef {
  EndpointGreeting(_i1.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _i2.Future<_i12.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i12.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _i1.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    _i1.AuthenticationKeyManager? authenticationKeyManager,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _i1.MethodCallContext,
      Object,
      StackTrace,
    )? onFailedCall,
    Function(_i1.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
  }) : super(
          host,
          _i13.Protocol(),
          securityContext: securityContext,
          authenticationKeyManager: authenticationKeyManager,
          streamingConnectionTimeout: streamingConnectionTimeout,
          connectionTimeout: connectionTimeout,
          onFailedCall: onFailedCall,
          onSucceededCall: onSucceededCall,
          disconnectStreamsOnLostInternetConnection:
              disconnectStreamsOnLostInternetConnection,
        ) {
    admin = EndpointAdmin(this);
    auth = EndpointAuth(this);
    checkIn = EndpointCheckIn(this);
    employee = EndpointEmployee(this);
    hotelInfo = EndpointHotelInfo(this);
    reservation = EndpointReservation(this);
    room = EndpointRoom(this);
    user = EndpointUser(this);
    greeting = EndpointGreeting(this);
  }

  late final EndpointAdmin admin;

  late final EndpointAuth auth;

  late final EndpointCheckIn checkIn;

  late final EndpointEmployee employee;

  late final EndpointHotelInfo hotelInfo;

  late final EndpointReservation reservation;

  late final EndpointRoom room;

  late final EndpointUser user;

  late final EndpointGreeting greeting;

  @override
  Map<String, _i1.EndpointRef> get endpointRefLookup => {
        'admin': admin,
        'auth': auth,
        'checkIn': checkIn,
        'employee': employee,
        'hotelInfo': hotelInfo,
        'reservation': reservation,
        'room': room,
        'user': user,
        'greeting': greeting,
      };

  @override
  Map<String, _i1.ModuleEndpointCaller> get moduleLookup => {};
}
