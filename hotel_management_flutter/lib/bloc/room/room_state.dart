part of 'room_bloc.dart';

class RoomError extends RoomState {
  final String message;

  const RoomError(this.message);

  @override
  List<Object?> get props => [message];
}

class RoomInitial extends RoomState {
  const RoomInitial();
}

class RoomLoaded extends RoomState {
  final List<Room> rooms;
  final List<RoomType> roomTypes;

  const RoomLoaded({
    required this.rooms,
    required this.roomTypes,
  });

  @override
  List<Object?> get props => [rooms, roomTypes];
}

class RoomLoading extends RoomState {
  const RoomLoading();
}

class RoomOperationSuccess extends RoomState {
  final String message;

  const RoomOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

abstract class RoomState extends Equatable {
  const RoomState();

  @override
  List<Object?> get props => [];
}
