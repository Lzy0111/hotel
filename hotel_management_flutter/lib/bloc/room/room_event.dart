part of 'room_bloc.dart';

abstract class RoomEvent extends Equatable {
  const RoomEvent();

  @override
  List<Object?> get props => [];
}

class LoadRoomsRequested extends RoomEvent {
  const LoadRoomsRequested();
}

class RefreshRoomsRequested extends RoomEvent {
  const RefreshRoomsRequested();
}

class AddRoomRequested extends RoomEvent {
  final String roomNumber;
  final int roomTypeId;
  final String status;
  final int? floor;
  final String? description;

  const AddRoomRequested({
    required this.roomNumber,
    required this.roomTypeId,
    required this.status,
    this.floor,
    this.description,
  });

  @override
  List<Object?> get props => [roomNumber, roomTypeId, status, floor, description];
}

class UpdateRoomRequested extends RoomEvent {
  final int id;
  final String? roomNumber;
  final int? roomTypeId;
  final String? status;
  final int? floor;
  final String? description;

  const UpdateRoomRequested({
    required this.id,
    this.roomNumber,
    this.roomTypeId,
    this.status,
    this.floor,
    this.description,
  });

  @override
  List<Object?> get props => [id, roomNumber, roomTypeId, status, floor, description];
}

class DeleteRoomRequested extends RoomEvent {
  final int roomId;

  const DeleteRoomRequested(this.roomId);

  @override
  List<Object?> get props => [roomId];
}

class ClearRoomOperationSuccess extends RoomEvent {
  const ClearRoomOperationSuccess();
}

