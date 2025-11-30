import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import '../room_type/room_type_repository.dart';
import 'room_repository.dart';

part 'room_event.dart';
part 'room_state.dart';

class RoomBloc extends Bloc<RoomEvent, RoomState> {
  final RoomRepository _roomRepository;
  final RoomTypeRepository _roomTypeRepository;

  RoomBloc({
    RoomRepository? roomRepository,
    RoomTypeRepository? roomTypeRepository,
  })  : _roomRepository = roomRepository ?? RoomRepository(),
        _roomTypeRepository = roomTypeRepository ?? RoomTypeRepository(),
        super(const RoomInitial()) {
    on<LoadRoomsRequested>(_onLoadRoomsRequested);
    on<RefreshRoomsRequested>(_onRefreshRoomsRequested);
    on<AddRoomRequested>(_onAddRoomRequested);
    on<UpdateRoomRequested>(_onUpdateRoomRequested);
    on<DeleteRoomRequested>(_onDeleteRoomRequested);
    on<ClearRoomOperationSuccess>(_onClearRoomOperationSuccess);
  }

  Future<void> _onLoadRoomsRequested(
    LoadRoomsRequested event,
    Emitter<RoomState> emit,
  ) async {
    emit(const RoomLoading());

    try {
      final rooms = await _roomRepository.getAllRooms();
      final roomTypes = await _roomTypeRepository.getAllRoomTypes();

      emit(RoomLoaded(rooms: rooms, roomTypes: roomTypes));
    } catch (e) {
      emit(RoomError(e.toString()));
    }
  }

  Future<void> _onRefreshRoomsRequested(
    RefreshRoomsRequested event,
    Emitter<RoomState> emit,
  ) async {
    if (state is RoomLoaded) {
      try {
        final rooms = await _roomRepository.getAllRooms();
        final roomTypes = await _roomTypeRepository.getAllRoomTypes();
        emit(RoomLoaded(rooms: rooms, roomTypes: roomTypes));
      } catch (e) {
      }
    } else {
      add(const LoadRoomsRequested());
    }
  }

  Future<void> _onAddRoomRequested(
    AddRoomRequested event,
    Emitter<RoomState> emit,
  ) async {
    try {
      await _roomRepository.createRoom(
        roomNumber: event.roomNumber,
        roomTypeId: event.roomTypeId,
        status: event.status,
        floor: event.floor,
        description: event.description,
      );

      final rooms = await _roomRepository.getAllRooms();
      final roomTypes = await _roomTypeRepository.getAllRoomTypes();

      emit(RoomLoaded(rooms: rooms, roomTypes: roomTypes));
      emit(RoomOperationSuccess('添加房间成功'));
    } catch (e) {
      emit(RoomError(e.toString()));
    }
  }

  Future<void> _onUpdateRoomRequested(
    UpdateRoomRequested event,
    Emitter<RoomState> emit,
  ) async {
    try {
      await _roomRepository.updateRoom(
        id: event.id,
        roomNumber: event.roomNumber,
        roomTypeId: event.roomTypeId,
        status: event.status,
        floor: event.floor,
        description: event.description,
      );

      final rooms = await _roomRepository.getAllRooms();
      final roomTypes = await _roomTypeRepository.getAllRoomTypes();

      emit(RoomLoaded(rooms: rooms, roomTypes: roomTypes));
      emit(RoomOperationSuccess('更新房间成功'));
    } catch (e) {
      emit(RoomError(e.toString()));
    }
  }

  Future<void> _onDeleteRoomRequested(
    DeleteRoomRequested event,
    Emitter<RoomState> emit,
  ) async {
    try {
      await _roomRepository.deleteRoom(event.roomId);

      final rooms = await _roomRepository.getAllRooms();
      final roomTypes = await _roomTypeRepository.getAllRoomTypes();

      emit(RoomLoaded(rooms: rooms, roomTypes: roomTypes));
      emit(RoomOperationSuccess('删除房间成功'));
    } catch (e) {
      emit(RoomError(e.toString()));
    }
  }

  void _onClearRoomOperationSuccess(
    ClearRoomOperationSuccess event,
    Emitter<RoomState> emit,
  ) {
    if (state is RoomOperationSuccess) {
      add(const LoadRoomsRequested());
    }
  }
}

