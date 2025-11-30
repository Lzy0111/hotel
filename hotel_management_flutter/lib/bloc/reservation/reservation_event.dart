part of 'reservation_bloc.dart';

abstract class ReservationEvent extends Equatable {
  const ReservationEvent();

  @override
  List<Object?> get props => [];
}

class LoadReservationsRequested extends ReservationEvent {
  const LoadReservationsRequested();
}

class LoadMyReservationsRequested extends ReservationEvent {
  const LoadMyReservationsRequested();
}

class RefreshReservationsRequested extends ReservationEvent {
  const RefreshReservationsRequested();
}

class CreateReservationRequested extends ReservationEvent {
  final int roomId;
  final DateTime checkInDate;
  final DateTime checkOutDate;
  final String guestName;
  final String guestPhone;
  final int? userId;
  final String? notes;

  const CreateReservationRequested({
    required this.roomId,
    required this.checkInDate,
    required this.checkOutDate,
    required this.guestName,
    required this.guestPhone,
    this.userId,
    this.notes,
  });

  @override
  List<Object?> get props => [
        roomId,
        checkInDate,
        checkOutDate,
        guestName,
        guestPhone,
        userId,
        notes,
      ];
}

class ConfirmReservationRequested extends ReservationEvent {
  final int reservationId;

  const ConfirmReservationRequested(this.reservationId);

  @override
  List<Object?> get props => [reservationId];
}

class CancelReservationRequested extends ReservationEvent {
  final int reservationId;

  const CancelReservationRequested(this.reservationId);

  @override
  List<Object?> get props => [reservationId];
}

class UpdateReservationRequested extends ReservationEvent {
  final int id;
  final DateTime? checkInDate;
  final DateTime? checkOutDate;
  final String? guestName;
  final String? guestPhone;
  final String? notes;

  const UpdateReservationRequested({
    required this.id,
    this.checkInDate,
    this.checkOutDate,
    this.guestName,
    this.guestPhone,
    this.notes,
  });

  @override
  List<Object?> get props => [
        id,
        checkInDate,
        checkOutDate,
        guestName,
        guestPhone,
        notes,
      ];
}

class ClearReservationOperationSuccess extends ReservationEvent {
  const ClearReservationOperationSuccess();
}

