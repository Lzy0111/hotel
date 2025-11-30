part of 'check_in_bloc.dart';

abstract class CheckInState extends Equatable {
  const CheckInState();

  @override
  List<Object?> get props => [];
}

class CheckInInitial extends CheckInState {
  const CheckInInitial();
}

class CheckInLoading extends CheckInState {
  const CheckInLoading();
}

class CheckInLoaded extends CheckInState {
  final List<CheckIn> checkIns;

  const CheckInLoaded({required this.checkIns});

  @override
  List<Object?> get props => [checkIns];
}

class CheckInError extends CheckInState {
  final String message;

  const CheckInError(this.message);

  @override
  List<Object?> get props => [message];
}

class CheckInOperationSuccess extends CheckInState {
  final String message;

  const CheckInOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

