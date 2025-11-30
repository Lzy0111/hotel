part of 'check_in_bloc.dart';

abstract class CheckInEvent extends Equatable {
  const CheckInEvent();

  @override
  List<Object?> get props => [];
}

class LoadCheckInsRequested extends CheckInEvent {
  const LoadCheckInsRequested();
}

class RefreshCheckInsRequested extends CheckInEvent {
  const RefreshCheckInsRequested();
}

class CheckOutRequested extends CheckInEvent {
  final int checkInId;

  const CheckOutRequested(this.checkInId);

  @override
  List<Object?> get props => [checkInId];
}

class ClearCheckInOperationSuccess extends CheckInEvent {
  const ClearCheckInOperationSuccess();
}

