part of 'reservation_bloc.dart';

abstract class ReservationState extends Equatable {
  const ReservationState();

  @override
  List<Object?> get props => [];
}

class ReservationInitial extends ReservationState {
  const ReservationInitial();
}

class ReservationLoading extends ReservationState {
  const ReservationLoading();
}

class ReservationLoaded extends ReservationState {
  final List<Reservation> reservations;

  const ReservationLoaded({required this.reservations});

  @override
  List<Object?> get props => [reservations];
}

class ReservationOperationSuccess extends ReservationState {
  final String message;

  const ReservationOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class ReservationError extends ReservationState {
  final String message;

  const ReservationError(this.message);

  @override
  List<Object?> get props => [message];
}

