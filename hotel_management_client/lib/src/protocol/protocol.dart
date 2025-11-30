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
import 'greeting.dart' as _i2;
import 'admin.dart' as _i3;
import 'auth_result.dart' as _i4;
import 'check_in.dart' as _i5;
import 'employee.dart' as _i6;
import 'hotel_info.dart' as _i7;
import 'reservation.dart' as _i8;
import 'room.dart' as _i9;
import 'room_type.dart' as _i10;
import 'user.dart' as _i11;
import 'package:hotel_management_client/src/protocol/admin.dart' as _i12;
import 'package:hotel_management_client/src/protocol/check_in.dart' as _i13;
import 'package:hotel_management_client/src/protocol/employee.dart' as _i14;
import 'package:hotel_management_client/src/protocol/reservation.dart' as _i15;
import 'package:hotel_management_client/src/protocol/room_type.dart' as _i16;
import 'package:hotel_management_client/src/protocol/room.dart' as _i17;
import 'package:hotel_management_client/src/protocol/user.dart' as _i18;
export 'greeting.dart';
export 'admin.dart';
export 'auth_result.dart';
export 'check_in.dart';
export 'employee.dart';
export 'hotel_info.dart';
export 'reservation.dart';
export 'room.dart';
export 'room_type.dart';
export 'user.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i2.Greeting) {
      return _i2.Greeting.fromJson(data) as T;
    }
    if (t == _i3.Admin) {
      return _i3.Admin.fromJson(data) as T;
    }
    if (t == _i4.AuthResult) {
      return _i4.AuthResult.fromJson(data) as T;
    }
    if (t == _i5.CheckIn) {
      return _i5.CheckIn.fromJson(data) as T;
    }
    if (t == _i6.Employee) {
      return _i6.Employee.fromJson(data) as T;
    }
    if (t == _i7.HotelInfo) {
      return _i7.HotelInfo.fromJson(data) as T;
    }
    if (t == _i8.Reservation) {
      return _i8.Reservation.fromJson(data) as T;
    }
    if (t == _i9.Room) {
      return _i9.Room.fromJson(data) as T;
    }
    if (t == _i10.RoomType) {
      return _i10.RoomType.fromJson(data) as T;
    }
    if (t == _i11.User) {
      return _i11.User.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Greeting?>()) {
      return (data != null ? _i2.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.Admin?>()) {
      return (data != null ? _i3.Admin.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.AuthResult?>()) {
      return (data != null ? _i4.AuthResult.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.CheckIn?>()) {
      return (data != null ? _i5.CheckIn.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Employee?>()) {
      return (data != null ? _i6.Employee.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.HotelInfo?>()) {
      return (data != null ? _i7.HotelInfo.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Reservation?>()) {
      return (data != null ? _i8.Reservation.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Room?>()) {
      return (data != null ? _i9.Room.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.RoomType?>()) {
      return (data != null ? _i10.RoomType.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.User?>()) {
      return (data != null ? _i11.User.fromJson(data) : null) as T;
    }
    if (t == List<_i12.Admin>) {
      return (data as List).map((e) => deserialize<_i12.Admin>(e)).toList()
          as T;
    }
    if (t == List<_i13.CheckIn>) {
      return (data as List).map((e) => deserialize<_i13.CheckIn>(e)).toList()
          as T;
    }
    if (t == List<_i14.Employee>) {
      return (data as List).map((e) => deserialize<_i14.Employee>(e)).toList()
          as T;
    }
    if (t == List<_i15.Reservation>) {
      return (data as List)
          .map((e) => deserialize<_i15.Reservation>(e))
          .toList() as T;
    }
    if (t == List<_i16.RoomType>) {
      return (data as List).map((e) => deserialize<_i16.RoomType>(e)).toList()
          as T;
    }
    if (t == List<_i17.Room>) {
      return (data as List).map((e) => deserialize<_i17.Room>(e)).toList() as T;
    }
    if (t == List<_i18.User>) {
      return (data as List).map((e) => deserialize<_i18.User>(e)).toList() as T;
    }
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i2.Greeting) {
      return 'Greeting';
    }
    if (data is _i3.Admin) {
      return 'Admin';
    }
    if (data is _i4.AuthResult) {
      return 'AuthResult';
    }
    if (data is _i5.CheckIn) {
      return 'CheckIn';
    }
    if (data is _i6.Employee) {
      return 'Employee';
    }
    if (data is _i7.HotelInfo) {
      return 'HotelInfo';
    }
    if (data is _i8.Reservation) {
      return 'Reservation';
    }
    if (data is _i9.Room) {
      return 'Room';
    }
    if (data is _i10.RoomType) {
      return 'RoomType';
    }
    if (data is _i11.User) {
      return 'User';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i2.Greeting>(data['data']);
    }
    if (dataClassName == 'Admin') {
      return deserialize<_i3.Admin>(data['data']);
    }
    if (dataClassName == 'AuthResult') {
      return deserialize<_i4.AuthResult>(data['data']);
    }
    if (dataClassName == 'CheckIn') {
      return deserialize<_i5.CheckIn>(data['data']);
    }
    if (dataClassName == 'Employee') {
      return deserialize<_i6.Employee>(data['data']);
    }
    if (dataClassName == 'HotelInfo') {
      return deserialize<_i7.HotelInfo>(data['data']);
    }
    if (dataClassName == 'Reservation') {
      return deserialize<_i8.Reservation>(data['data']);
    }
    if (dataClassName == 'Room') {
      return deserialize<_i9.Room>(data['data']);
    }
    if (dataClassName == 'RoomType') {
      return deserialize<_i10.RoomType>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_i11.User>(data['data']);
    }
    return super.deserializeByClassName(data);
  }
}
