part of 'room_type_bloc.dart';

abstract class RoomTypeEvent extends Equatable {
  const RoomTypeEvent();

  @override
  List<Object?> get props => [];
}

class LoadRoomTypesRequested extends RoomTypeEvent {
  const LoadRoomTypesRequested();
}

class RefreshRoomTypesRequested extends RoomTypeEvent {
  const RefreshRoomTypesRequested();
}

class AddRoomTypeRequested extends RoomTypeEvent {
  final String name;
  final double price;
  final int maxOccupancy;
  final String? description;
  final double? area;
  final String? facilities;

  const AddRoomTypeRequested({
    required this.name,
    required this.price,
    required this.maxOccupancy,
    this.description,
    this.area,
    this.facilities,
  });

  @override
  List<Object?> get props => [name, price, maxOccupancy, description, area, facilities];
}

class UpdateRoomTypeRequested extends RoomTypeEvent {
  final int id;
  final String? name;
  final double? price;
  final int? maxOccupancy;
  final String? description;
  final double? area;
  final String? facilities;

  const UpdateRoomTypeRequested({
    required this.id,
    this.name,
    this.price,
    this.maxOccupancy,
    this.description,
    this.area,
    this.facilities,
  });

  @override
  List<Object?> get props => [id, name, price, maxOccupancy, description, area, facilities];
}

class DeleteRoomTypeRequested extends RoomTypeEvent {
  final int roomTypeId;

  const DeleteRoomTypeRequested(this.roomTypeId);

  @override
  List<Object?> get props => [roomTypeId];
}

class ClearRoomTypeOperationSuccess extends RoomTypeEvent {
  const ClearRoomTypeOperationSuccess();
}

