part of 'hotel_info_bloc.dart';

class ClearHotelInfoOperationSuccess extends HotelInfoEvent {
  const ClearHotelInfoOperationSuccess();
}

abstract class HotelInfoEvent extends Equatable {
  const HotelInfoEvent();

  @override
  List<Object?> get props => [];
}

class LoadHotelInfoRequested extends HotelInfoEvent {
  const LoadHotelInfoRequested();
}

class RefreshHotelInfoRequested extends HotelInfoEvent {
  const RefreshHotelInfoRequested();
}

class UpdateHotelInfoRequested extends HotelInfoEvent {
  final String name;
  final String description;
  final String address;
  final String phone;
  final String? email;

  const UpdateHotelInfoRequested({
    required this.name,
    required this.description,
    required this.address,
    required this.phone,
    this.email,
  });

  @override
  List<Object?> get props => [name, description, address, phone, email];
}
