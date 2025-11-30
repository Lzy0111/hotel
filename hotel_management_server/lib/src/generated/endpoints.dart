/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import '../endpoints/admin_endpoint.dart' as _i2;
import '../endpoints/auth_endpoint.dart' as _i3;
import '../endpoints/check_in_endpoint.dart' as _i4;
import '../endpoints/employee_endpoint.dart' as _i5;
import '../endpoints/hotel_info_endpoint.dart' as _i6;
import '../endpoints/reservation_endpoint.dart' as _i7;
import '../endpoints/room_endpoint.dart' as _i8;
import '../endpoints/user_endpoint.dart' as _i9;
import '../greeting_endpoint.dart' as _i10;

class Endpoints extends _i1.EndpointDispatch {
  @override
  void initializeEndpoints(_i1.Server server) {
    var endpoints = <String, _i1.Endpoint>{
      'admin': _i2.AdminEndpoint()
        ..initialize(
          server,
          'admin',
          null,
        ),
      'auth': _i3.AuthEndpoint()
        ..initialize(
          server,
          'auth',
          null,
        ),
      'checkIn': _i4.CheckInEndpoint()
        ..initialize(
          server,
          'checkIn',
          null,
        ),
      'employee': _i5.EmployeeEndpoint()
        ..initialize(
          server,
          'employee',
          null,
        ),
      'hotelInfo': _i6.HotelInfoEndpoint()
        ..initialize(
          server,
          'hotelInfo',
          null,
        ),
      'reservation': _i7.ReservationEndpoint()
        ..initialize(
          server,
          'reservation',
          null,
        ),
      'room': _i8.RoomEndpoint()
        ..initialize(
          server,
          'room',
          null,
        ),
      'user': _i9.UserEndpoint()
        ..initialize(
          server,
          'user',
          null,
        ),
      'greeting': _i10.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['admin'] = _i1.EndpointConnector(
      name: 'admin',
      endpoint: endpoints['admin']!,
      methodConnectors: {
        'getAdminById': _i1.MethodConnector(
          name: 'getAdminById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['admin'] as _i2.AdminEndpoint).getAdminById(
            session,
            params['id'],
          ),
        ),
        'getAllAdmins': _i1.MethodConnector(
          name: 'getAllAdmins',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['admin'] as _i2.AdminEndpoint).getAllAdmins(session),
        ),
        'getAdminByUsername': _i1.MethodConnector(
          name: 'getAdminByUsername',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['admin'] as _i2.AdminEndpoint).getAdminByUsername(
            session,
            params['username'],
          ),
        ),
        'updateAdmin': _i1.MethodConnector(
          name: 'updateAdmin',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'realName': _i1.ParameterDescription(
              name: 'realName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'phone': _i1.ParameterDescription(
              name: 'phone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['admin'] as _i2.AdminEndpoint).updateAdmin(
            session,
            params['id'],
            params['realName'],
            params['phone'],
            params['email'],
          ),
        ),
        'changePassword': _i1.MethodConnector(
          name: 'changePassword',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'oldPassword': _i1.ParameterDescription(
              name: 'oldPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['admin'] as _i2.AdminEndpoint).changePassword(
            session,
            params['id'],
            params['oldPassword'],
            params['newPassword'],
          ),
        ),
      },
    );
    connectors['auth'] = _i1.EndpointConnector(
      name: 'auth',
      endpoint: endpoints['auth']!,
      methodConnectors: {
        'loginUser': _i1.MethodConnector(
          name: 'loginUser',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['auth'] as _i3.AuthEndpoint).loginUser(
            session,
            params['username'],
            params['password'],
          ),
        ),
        'loginEmployee': _i1.MethodConnector(
          name: 'loginEmployee',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['auth'] as _i3.AuthEndpoint).loginEmployee(
            session,
            params['username'],
            params['password'],
          ),
        ),
        'loginAdmin': _i1.MethodConnector(
          name: 'loginAdmin',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['auth'] as _i3.AuthEndpoint).loginAdmin(
            session,
            params['username'],
            params['password'],
          ),
        ),
      },
    );
    connectors['checkIn'] = _i1.EndpointConnector(
      name: 'checkIn',
      endpoint: endpoints['checkIn']!,
      methodConnectors: {
        'createCheckIn': _i1.MethodConnector(
          name: 'createCheckIn',
          params: {
            'reservationId': _i1.ParameterDescription(
              name: 'reservationId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'actualGuests': _i1.ParameterDescription(
              name: 'actualGuests',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'notes': _i1.ParameterDescription(
              name: 'notes',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['checkIn'] as _i4.CheckInEndpoint).createCheckIn(
            session,
            params['reservationId'],
            params['actualGuests'],
            params['notes'],
          ),
        ),
        'checkOut': _i1.MethodConnector(
          name: 'checkOut',
          params: {
            'checkInId': _i1.ParameterDescription(
              name: 'checkInId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['checkIn'] as _i4.CheckInEndpoint).checkOut(
            session,
            params['checkInId'],
          ),
        ),
        'getAllCheckIns': _i1.MethodConnector(
          name: 'getAllCheckIns',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['checkIn'] as _i4.CheckInEndpoint)
                  .getAllCheckIns(session),
        ),
        'getCheckInById': _i1.MethodConnector(
          name: 'getCheckInById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['checkIn'] as _i4.CheckInEndpoint).getCheckInById(
            session,
            params['id'],
          ),
        ),
        'getCheckInByReservationId': _i1.MethodConnector(
          name: 'getCheckInByReservationId',
          params: {
            'reservationId': _i1.ParameterDescription(
              name: 'reservationId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['checkIn'] as _i4.CheckInEndpoint)
                  .getCheckInByReservationId(
            session,
            params['reservationId'],
          ),
        ),
        'getActiveCheckIns': _i1.MethodConnector(
          name: 'getActiveCheckIns',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['checkIn'] as _i4.CheckInEndpoint)
                  .getActiveCheckIns(session),
        ),
        'updateCheckIn': _i1.MethodConnector(
          name: 'updateCheckIn',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'actualGuests': _i1.ParameterDescription(
              name: 'actualGuests',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'notes': _i1.ParameterDescription(
              name: 'notes',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['checkIn'] as _i4.CheckInEndpoint).updateCheckIn(
            session,
            params['id'],
            params['actualGuests'],
            params['notes'],
          ),
        ),
      },
    );
    connectors['employee'] = _i1.EndpointConnector(
      name: 'employee',
      endpoint: endpoints['employee']!,
      methodConnectors: {
        'createEmployee': _i1.MethodConnector(
          name: 'createEmployee',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'realName': _i1.ParameterDescription(
              name: 'realName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'phone': _i1.ParameterDescription(
              name: 'phone',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'position': _i1.ParameterDescription(
              name: 'position',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee'] as _i5.EmployeeEndpoint).createEmployee(
            session,
            params['username'],
            params['password'],
            params['realName'],
            params['phone'],
            params['position'],
            params['email'],
          ),
        ),
        'getAllEmployees': _i1.MethodConnector(
          name: 'getAllEmployees',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee'] as _i5.EmployeeEndpoint)
                  .getAllEmployees(session),
        ),
        'getEmployeeById': _i1.MethodConnector(
          name: 'getEmployeeById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee'] as _i5.EmployeeEndpoint).getEmployeeById(
            session,
            params['id'],
          ),
        ),
        'updateEmployee': _i1.MethodConnector(
          name: 'updateEmployee',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'realName': _i1.ParameterDescription(
              name: 'realName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'phone': _i1.ParameterDescription(
              name: 'phone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'position': _i1.ParameterDescription(
              name: 'position',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee'] as _i5.EmployeeEndpoint).updateEmployee(
            session,
            params['id'],
            params['realName'],
            params['phone'],
            params['position'],
            params['email'],
          ),
        ),
        'deleteEmployee': _i1.MethodConnector(
          name: 'deleteEmployee',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['employee'] as _i5.EmployeeEndpoint).deleteEmployee(
            session,
            params['id'],
          ),
        ),
      },
    );
    connectors['hotelInfo'] = _i1.EndpointConnector(
      name: 'hotelInfo',
      endpoint: endpoints['hotelInfo']!,
      methodConnectors: {
        'getHotelInfo': _i1.MethodConnector(
          name: 'getHotelInfo',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['hotelInfo'] as _i6.HotelInfoEndpoint)
                  .getHotelInfo(session),
        ),
        'updateHotelInfo': _i1.MethodConnector(
          name: 'updateHotelInfo',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'address': _i1.ParameterDescription(
              name: 'address',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'phone': _i1.ParameterDescription(
              name: 'phone',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['hotelInfo'] as _i6.HotelInfoEndpoint).updateHotelInfo(
            session,
            params['name'],
            params['description'],
            params['address'],
            params['phone'],
            params['email'],
          ),
        ),
      },
    );
    connectors['reservation'] = _i1.EndpointConnector(
      name: 'reservation',
      endpoint: endpoints['reservation']!,
      methodConnectors: {
        'createReservation': _i1.MethodConnector(
          name: 'createReservation',
          params: {
            'roomId': _i1.ParameterDescription(
              name: 'roomId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'checkInDate': _i1.ParameterDescription(
              name: 'checkInDate',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'checkOutDate': _i1.ParameterDescription(
              name: 'checkOutDate',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'guestName': _i1.ParameterDescription(
              name: 'guestName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'guestPhone': _i1.ParameterDescription(
              name: 'guestPhone',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'notes': _i1.ParameterDescription(
              name: 'notes',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reservation'] as _i7.ReservationEndpoint)
                  .createReservation(
            session,
            params['roomId'],
            params['checkInDate'],
            params['checkOutDate'],
            params['guestName'],
            params['guestPhone'],
            params['userId'],
            params['notes'],
          ),
        ),
        'getAllReservations': _i1.MethodConnector(
          name: 'getAllReservations',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reservation'] as _i7.ReservationEndpoint)
                  .getAllReservations(session),
        ),
        'getReservationsByUserId': _i1.MethodConnector(
          name: 'getReservationsByUserId',
          params: {
            'userId': _i1.ParameterDescription(
              name: 'userId',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reservation'] as _i7.ReservationEndpoint)
                  .getReservationsByUserId(
            session,
            params['userId'],
          ),
        ),
        'getReservationById': _i1.MethodConnector(
          name: 'getReservationById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reservation'] as _i7.ReservationEndpoint)
                  .getReservationById(
            session,
            params['id'],
          ),
        ),
        'confirmReservation': _i1.MethodConnector(
          name: 'confirmReservation',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reservation'] as _i7.ReservationEndpoint)
                  .confirmReservation(
            session,
            params['id'],
          ),
        ),
        'cancelReservation': _i1.MethodConnector(
          name: 'cancelReservation',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reservation'] as _i7.ReservationEndpoint)
                  .cancelReservation(
            session,
            params['id'],
          ),
        ),
        'updateReservation': _i1.MethodConnector(
          name: 'updateReservation',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'checkInDate': _i1.ParameterDescription(
              name: 'checkInDate',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'checkOutDate': _i1.ParameterDescription(
              name: 'checkOutDate',
              type: _i1.getType<DateTime?>(),
              nullable: true,
            ),
            'guestName': _i1.ParameterDescription(
              name: 'guestName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'guestPhone': _i1.ParameterDescription(
              name: 'guestPhone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'notes': _i1.ParameterDescription(
              name: 'notes',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reservation'] as _i7.ReservationEndpoint)
                  .updateReservation(
            session,
            params['id'],
            params['checkInDate'],
            params['checkOutDate'],
            params['guestName'],
            params['guestPhone'],
            params['notes'],
          ),
        ),
        'deleteReservation': _i1.MethodConnector(
          name: 'deleteReservation',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['reservation'] as _i7.ReservationEndpoint)
                  .deleteReservation(
            session,
            params['id'],
          ),
        ),
      },
    );
    connectors['room'] = _i1.EndpointConnector(
      name: 'room',
      endpoint: endpoints['room']!,
      methodConnectors: {
        'createRoomType': _i1.MethodConnector(
          name: 'createRoomType',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'price': _i1.ParameterDescription(
              name: 'price',
              type: _i1.getType<double>(),
              nullable: false,
            ),
            'maxOccupancy': _i1.ParameterDescription(
              name: 'maxOccupancy',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'area': _i1.ParameterDescription(
              name: 'area',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
            'facilities': _i1.ParameterDescription(
              name: 'facilities',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).createRoomType(
            session,
            params['name'],
            params['price'],
            params['maxOccupancy'],
            params['description'],
            params['area'],
            params['facilities'],
          ),
        ),
        'getAllRoomTypes': _i1.MethodConnector(
          name: 'getAllRoomTypes',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).getAllRoomTypes(session),
        ),
        'getRoomTypeById': _i1.MethodConnector(
          name: 'getRoomTypeById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).getRoomTypeById(
            session,
            params['id'],
          ),
        ),
        'updateRoomType': _i1.MethodConnector(
          name: 'updateRoomType',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'price': _i1.ParameterDescription(
              name: 'price',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
            'maxOccupancy': _i1.ParameterDescription(
              name: 'maxOccupancy',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'area': _i1.ParameterDescription(
              name: 'area',
              type: _i1.getType<double?>(),
              nullable: true,
            ),
            'facilities': _i1.ParameterDescription(
              name: 'facilities',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).updateRoomType(
            session,
            params['id'],
            params['name'],
            params['price'],
            params['maxOccupancy'],
            params['description'],
            params['area'],
            params['facilities'],
          ),
        ),
        'deleteRoomType': _i1.MethodConnector(
          name: 'deleteRoomType',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).deleteRoomType(
            session,
            params['id'],
          ),
        ),
        'createRoom': _i1.MethodConnector(
          name: 'createRoom',
          params: {
            'roomNumber': _i1.ParameterDescription(
              name: 'roomNumber',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'roomTypeId': _i1.ParameterDescription(
              name: 'roomTypeId',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'floor': _i1.ParameterDescription(
              name: 'floor',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).createRoom(
            session,
            params['roomNumber'],
            params['roomTypeId'],
            params['status'],
            params['floor'],
            params['description'],
          ),
        ),
        'getAllRooms': _i1.MethodConnector(
          name: 'getAllRooms',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).getAllRooms(session),
        ),
        'getRoomById': _i1.MethodConnector(
          name: 'getRoomById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).getRoomById(
            session,
            params['id'],
          ),
        ),
        'getRoomsByStatus': _i1.MethodConnector(
          name: 'getRoomsByStatus',
          params: {
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).getRoomsByStatus(
            session,
            params['status'],
          ),
        ),
        'updateRoom': _i1.MethodConnector(
          name: 'updateRoom',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'roomNumber': _i1.ParameterDescription(
              name: 'roomNumber',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'roomTypeId': _i1.ParameterDescription(
              name: 'roomTypeId',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'status': _i1.ParameterDescription(
              name: 'status',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'floor': _i1.ParameterDescription(
              name: 'floor',
              type: _i1.getType<int?>(),
              nullable: true,
            ),
            'description': _i1.ParameterDescription(
              name: 'description',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).updateRoom(
            session,
            params['id'],
            params['roomNumber'],
            params['roomTypeId'],
            params['status'],
            params['floor'],
            params['description'],
          ),
        ),
        'deleteRoom': _i1.MethodConnector(
          name: 'deleteRoom',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).deleteRoom(
            session,
            params['id'],
          ),
        ),
        'getAvailableRooms': _i1.MethodConnector(
          name: 'getAvailableRooms',
          params: {
            'checkInDate': _i1.ParameterDescription(
              name: 'checkInDate',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
            'checkOutDate': _i1.ParameterDescription(
              name: 'checkOutDate',
              type: _i1.getType<DateTime>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['room'] as _i8.RoomEndpoint).getAvailableRooms(
            session,
            params['checkInDate'],
            params['checkOutDate'],
          ),
        ),
      },
    );
    connectors['user'] = _i1.EndpointConnector(
      name: 'user',
      endpoint: endpoints['user']!,
      methodConnectors: {
        'registerUser': _i1.MethodConnector(
          name: 'registerUser',
          params: {
            'username': _i1.ParameterDescription(
              name: 'username',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'password': _i1.ParameterDescription(
              name: 'password',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'realName': _i1.ParameterDescription(
              name: 'realName',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'phone': _i1.ParameterDescription(
              name: 'phone',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user'] as _i9.UserEndpoint).registerUser(
            session,
            params['username'],
            params['password'],
            params['realName'],
            params['phone'],
            params['email'],
          ),
        ),
        'getAllUsers': _i1.MethodConnector(
          name: 'getAllUsers',
          params: {},
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user'] as _i9.UserEndpoint).getAllUsers(session),
        ),
        'getUserById': _i1.MethodConnector(
          name: 'getUserById',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user'] as _i9.UserEndpoint).getUserById(
            session,
            params['id'],
          ),
        ),
        'updateUser': _i1.MethodConnector(
          name: 'updateUser',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'realName': _i1.ParameterDescription(
              name: 'realName',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'phone': _i1.ParameterDescription(
              name: 'phone',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
            'email': _i1.ParameterDescription(
              name: 'email',
              type: _i1.getType<String?>(),
              nullable: true,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user'] as _i9.UserEndpoint).updateUser(
            session,
            params['id'],
            params['realName'],
            params['phone'],
            params['email'],
          ),
        ),
        'deleteUser': _i1.MethodConnector(
          name: 'deleteUser',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user'] as _i9.UserEndpoint).deleteUser(
            session,
            params['id'],
          ),
        ),
        'changePassword': _i1.MethodConnector(
          name: 'changePassword',
          params: {
            'id': _i1.ParameterDescription(
              name: 'id',
              type: _i1.getType<int>(),
              nullable: false,
            ),
            'oldPassword': _i1.ParameterDescription(
              name: 'oldPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
            'newPassword': _i1.ParameterDescription(
              name: 'newPassword',
              type: _i1.getType<String>(),
              nullable: false,
            ),
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['user'] as _i9.UserEndpoint).changePassword(
            session,
            params['id'],
            params['oldPassword'],
            params['newPassword'],
          ),
        ),
      },
    );
    connectors['greeting'] = _i1.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _i1.MethodConnector(
          name: 'hello',
          params: {
            'name': _i1.ParameterDescription(
              name: 'name',
              type: _i1.getType<String>(),
              nullable: false,
            )
          },
          call: (
            _i1.Session session,
            Map<String, dynamic> params,
          ) async =>
              (endpoints['greeting'] as _i10.GreetingEndpoint).hello(
            session,
            params['name'],
          ),
        )
      },
    );
  }
}
