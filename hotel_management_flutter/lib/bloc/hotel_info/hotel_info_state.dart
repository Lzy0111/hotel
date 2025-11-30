part of 'hotel_info_bloc.dart';

class HotelInfoError extends HotelInfoState {
  final String message;

  const HotelInfoError(this.message);

  @override
  List<Object?> get props => [message];
}

class HotelInfoInitial extends HotelInfoState {
  const HotelInfoInitial();
}

class HotelInfoLoaded extends HotelInfoState {
  final HotelInfo hotelInfo;

  const HotelInfoLoaded({required this.hotelInfo});

  @override
  List<Object?> get props => [hotelInfo];
}

class HotelInfoLoading extends HotelInfoState {
  const HotelInfoLoading();
}

class HotelInfoOperationSuccess extends HotelInfoState {
  final String message;

  const HotelInfoOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

abstract class HotelInfoState extends Equatable {
  const HotelInfoState();

  @override
  List<Object?> get props => [];
}
