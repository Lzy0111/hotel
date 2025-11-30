import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import 'reservation_repository.dart';

part 'reservation_event.dart';
part 'reservation_state.dart';

class ReservationBloc extends Bloc<ReservationEvent, ReservationState> {
  final ReservationRepository _repository;
  bool _isLoadingMyReservations = false;

  ReservationBloc({ReservationRepository? repository})
      : _repository = repository ?? ReservationRepository(),
        super(const ReservationInitial()) {
    on<LoadReservationsRequested>(_onLoadReservationsRequested);
    on<LoadMyReservationsRequested>(_onLoadMyReservationsRequested);
    on<RefreshReservationsRequested>(_onRefreshReservationsRequested);
    on<CreateReservationRequested>(_onCreateReservationRequested);
    on<ConfirmReservationRequested>(_onConfirmReservationRequested);
    on<CancelReservationRequested>(_onCancelReservationRequested);
    on<UpdateReservationRequested>(_onUpdateReservationRequested);
    on<ClearReservationOperationSuccess>(_onClearReservationOperationSuccess);
  }

  Future<void> _onLoadReservationsRequested(
    LoadReservationsRequested event,
    Emitter<ReservationState> emit,
  ) async {
    _isLoadingMyReservations = false;
    emit(const ReservationLoading());

    try {
      final reservations = await _repository.getAllReservations();
      emit(ReservationLoaded(reservations: reservations));
    } catch (e) {
      emit(ReservationError(e.toString()));
    }
  }

  Future<void> _onLoadMyReservationsRequested(
    LoadMyReservationsRequested event,
    Emitter<ReservationState> emit,
  ) async {
    _isLoadingMyReservations = true;
    emit(const ReservationLoading());

    try {
      final reservations = await _repository.getMyReservations();
      emit(ReservationLoaded(reservations: reservations));
    } catch (e) {
      emit(ReservationError(e.toString()));
    } finally {
      _isLoadingMyReservations = false;
    }
  }

  Future<void> _onRefreshReservationsRequested(
    RefreshReservationsRequested event,
    Emitter<ReservationState> emit,
  ) async {
    if (state is ReservationLoaded) {
      try {
        if (_isLoadingMyReservations) {
          final reservations = await _repository.getMyReservations();
          emit(ReservationLoaded(reservations: reservations));
        } else {
          final reservations = await _repository.getAllReservations();
          emit(ReservationLoaded(reservations: reservations));
        }
      } catch (e) {
      }
    } else {
      if (_isLoadingMyReservations) {
        add(const LoadMyReservationsRequested());
      } else {
        add(const LoadReservationsRequested());
      }
    }
  }

  Future<void> _onCreateReservationRequested(
    CreateReservationRequested event,
    Emitter<ReservationState> emit,
  ) async {
    try {
      await _repository.createReservation(
        roomId: event.roomId,
        checkInDate: event.checkInDate,
        checkOutDate: event.checkOutDate,
        guestName: event.guestName,
        guestPhone: event.guestPhone,
        userId: event.userId,
        notes: event.notes,
      );

      final reservations = await _repository.getAllReservations();
      emit(ReservationLoaded(reservations: reservations));
      emit(const ReservationOperationSuccess('预订成功'));
    } catch (e) {
      emit(ReservationError(e.toString()));
    }
  }

  Future<void> _onConfirmReservationRequested(
    ConfirmReservationRequested event,
    Emitter<ReservationState> emit,
  ) async {
    try {
      await _repository.confirmReservation(event.reservationId);

      final reservations = await _repository.getAllReservations();
      emit(ReservationLoaded(reservations: reservations));
      emit(const ReservationOperationSuccess('确认预订成功'));
    } catch (e) {
      emit(ReservationError(e.toString()));
    }
  }

  Future<void> _onCancelReservationRequested(
    CancelReservationRequested event,
    Emitter<ReservationState> emit,
  ) async {
    try {
      await _repository.cancelReservation(event.reservationId);

      final reservations = await _repository.getAllReservations();
      emit(ReservationLoaded(reservations: reservations));
      emit(const ReservationOperationSuccess('取消预订成功'));
    } catch (e) {
      emit(ReservationError(e.toString()));
    }
  }

  Future<void> _onUpdateReservationRequested(
    UpdateReservationRequested event,
    Emitter<ReservationState> emit,
  ) async {
    try {
      await _repository.updateReservation(
        id: event.id,
        checkInDate: event.checkInDate,
        checkOutDate: event.checkOutDate,
        guestName: event.guestName,
        guestPhone: event.guestPhone,
        notes: event.notes,
      );

      final reservations = await _repository.getAllReservations();
      emit(ReservationLoaded(reservations: reservations));
      emit(const ReservationOperationSuccess('更新预订成功'));
    } catch (e) {
      emit(ReservationError(e.toString()));
    }
  }

  void _onClearReservationOperationSuccess(
    ClearReservationOperationSuccess event,
    Emitter<ReservationState> emit,
  ) {
    if (state is ReservationOperationSuccess) {
      add(const LoadReservationsRequested());
    }
  }
}

