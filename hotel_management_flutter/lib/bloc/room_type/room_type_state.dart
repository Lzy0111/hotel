part of 'room_type_bloc.dart';

abstract class RoomTypeState extends Equatable {
  const RoomTypeState();

  @override
  List<Object?> get props => [];
}

class RoomTypeInitial extends RoomTypeState {
  const RoomTypeInitial();
}

class RoomTypeLoading extends RoomTypeState {
  const RoomTypeLoading();
}

class RoomTypeLoaded extends RoomTypeState {
  final List<RoomType> roomTypes;

  const RoomTypeLoaded({required this.roomTypes});

  @override
  List<Object?> get props => [roomTypes];
}

class RoomTypeOperationSuccess extends RoomTypeState {
  final String message;

  const RoomTypeOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class RoomTypeError extends RoomTypeState {
  final String message;

  const RoomTypeError(this.message);

  @override
  List<Object?> get props => [message];
}

