import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import 'room_type_repository.dart';

part 'room_type_event.dart';
part 'room_type_state.dart';

class RoomTypeBloc extends Bloc<RoomTypeEvent, RoomTypeState> {
  final RoomTypeRepository _repository;

  RoomTypeBloc({RoomTypeRepository? repository})
      : _repository = repository ?? RoomTypeRepository(),
        super(const RoomTypeInitial()) {
    on<LoadRoomTypesRequested>(_onLoadRoomTypesRequested);
    on<RefreshRoomTypesRequested>(_onRefreshRoomTypesRequested);
    on<AddRoomTypeRequested>(_onAddRoomTypeRequested);
    on<UpdateRoomTypeRequested>(_onUpdateRoomTypeRequested);
    on<DeleteRoomTypeRequested>(_onDeleteRoomTypeRequested);
    on<ClearRoomTypeOperationSuccess>(_onClearRoomTypeOperationSuccess);
  }

  Future<void> _onAddRoomTypeRequested(
    AddRoomTypeRequested event,
    Emitter<RoomTypeState> emit,
  ) async {
    try {
      await _repository.createRoomType(
        name: event.name,
        price: event.price,
        maxOccupancy: event.maxOccupancy,
        description: event.description,
        area: event.area,
        facilities: event.facilities,
      );

      final roomTypes = await _repository.getAllRoomTypes();
      emit(RoomTypeLoaded(roomTypes: roomTypes));
      emit(RoomTypeOperationSuccess('添加房间类型成功'));
    } catch (e) {
      emit(RoomTypeError(e.toString()));
    }
  }

  void _onClearRoomTypeOperationSuccess(
    ClearRoomTypeOperationSuccess event,
    Emitter<RoomTypeState> emit,
  ) {
    if (state is RoomTypeOperationSuccess) {
      add(const LoadRoomTypesRequested());
    }
  }

  Future<void> _onDeleteRoomTypeRequested(
    DeleteRoomTypeRequested event,
    Emitter<RoomTypeState> emit,
  ) async {
    try {
      await _repository.deleteRoomType(event.roomTypeId);

      final roomTypes = await _repository.getAllRoomTypes();
      emit(RoomTypeLoaded(roomTypes: roomTypes));
      emit(RoomTypeOperationSuccess('删除房间类型成功'));
    } catch (e) {
      emit(RoomTypeError(e.toString()));
    }
  }

  Future<void> _onLoadRoomTypesRequested(
    LoadRoomTypesRequested event,
    Emitter<RoomTypeState> emit,
  ) async {
    emit(const RoomTypeLoading());

    try {
      final roomTypes = await _repository.getAllRoomTypes();
      emit(RoomTypeLoaded(roomTypes: roomTypes));
    } catch (e) {
      emit(RoomTypeError(e.toString()));
    }
  }

  Future<void> _onRefreshRoomTypesRequested(
    RefreshRoomTypesRequested event,
    Emitter<RoomTypeState> emit,
  ) async {
    if (state is RoomTypeLoaded) {
      try {
        final roomTypes = await _repository.getAllRoomTypes();
        emit(RoomTypeLoaded(roomTypes: roomTypes));
      } catch (e) {}
    } else {
      add(const LoadRoomTypesRequested());
    }
  }

  Future<void> _onUpdateRoomTypeRequested(
    UpdateRoomTypeRequested event,
    Emitter<RoomTypeState> emit,
  ) async {
    try {
      await _repository.updateRoomType(
        id: event.id,
        name: event.name,
        price: event.price,
        maxOccupancy: event.maxOccupancy,
        description: event.description,
        area: event.area,
        facilities: event.facilities,
      );

      final roomTypes = await _repository.getAllRoomTypes();
      emit(RoomTypeLoaded(roomTypes: roomTypes));
      emit(RoomTypeOperationSuccess('更新房间类型成功'));
    } catch (e) {
      emit(RoomTypeError(e.toString()));
    }
  }
}
