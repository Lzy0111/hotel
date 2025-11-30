import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import 'check_in_repository.dart';

part 'check_in_event.dart';
part 'check_in_state.dart';

class CheckInBloc extends Bloc<CheckInEvent, CheckInState> {
  final CheckInRepository _repository;

  CheckInBloc({
    CheckInRepository? repository,
  })  : _repository = repository ?? CheckInRepository(),
        super(const CheckInInitial()) {
    on<LoadCheckInsRequested>(_onLoadCheckInsRequested);
    on<RefreshCheckInsRequested>(_onRefreshCheckInsRequested);
    on<CheckOutRequested>(_onCheckOutRequested);
    on<ClearCheckInOperationSuccess>(_onClearCheckInOperationSuccess);
  }

  Future<void> _onLoadCheckInsRequested(
    LoadCheckInsRequested event,
    Emitter<CheckInState> emit,
  ) async {
    emit(const CheckInLoading());

    try {
      final checkIns = await _repository.getAllCheckIns();
      emit(CheckInLoaded(checkIns: checkIns));
    } catch (e) {
      emit(CheckInError(e.toString()));
    }
  }

  Future<void> _onRefreshCheckInsRequested(
    RefreshCheckInsRequested event,
    Emitter<CheckInState> emit,
  ) async {
    if (state is CheckInLoaded) {
      try {
        final checkIns = await _repository.getAllCheckIns();
        emit(CheckInLoaded(checkIns: checkIns));
      } catch (e) {
        emit(CheckInError(e.toString()));
      }
    } else {
      add(const LoadCheckInsRequested());
    }
  }

  Future<void> _onCheckOutRequested(
    CheckOutRequested event,
    Emitter<CheckInState> emit,
  ) async {
    try {
      await _repository.checkOut(event.checkInId);
      emit(const CheckInOperationSuccess('退房成功'));
      final checkIns = await _repository.getAllCheckIns();
      emit(CheckInLoaded(checkIns: checkIns));
    } catch (e) {
      emit(CheckInError(e.toString()));
    }
  }

  void _onClearCheckInOperationSuccess(
    ClearCheckInOperationSuccess event,
    Emitter<CheckInState> emit,
  ) {
    if (state is CheckInOperationSuccess) {
      add(const LoadCheckInsRequested());
    }
  }
}

