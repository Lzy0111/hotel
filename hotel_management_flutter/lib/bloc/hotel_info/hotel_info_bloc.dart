import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import 'hotel_info_repository.dart';

part 'hotel_info_event.dart';
part 'hotel_info_state.dart';

class HotelInfoBloc extends Bloc<HotelInfoEvent, HotelInfoState> {
  final HotelInfoRepository _repository;

  HotelInfoBloc({
    HotelInfoRepository? repository,
  })  : _repository = repository ?? HotelInfoRepository(),
        super(const HotelInfoInitial()) {
    on<LoadHotelInfoRequested>(_onLoadHotelInfoRequested);
    on<RefreshHotelInfoRequested>(_onRefreshHotelInfoRequested);
    on<UpdateHotelInfoRequested>(_onUpdateHotelInfoRequested);
    on<ClearHotelInfoOperationSuccess>(_onClearHotelInfoOperationSuccess);
  }

  void _onClearHotelInfoOperationSuccess(
    ClearHotelInfoOperationSuccess event,
    Emitter<HotelInfoState> emit,
  ) {
  }

  Future<void> _onLoadHotelInfoRequested(
    LoadHotelInfoRequested event,
    Emitter<HotelInfoState> emit,
  ) async {
    emit(const HotelInfoLoading());

    try {
      final hotelInfo = await _repository.getHotelInfo();
      emit(HotelInfoLoaded(hotelInfo: hotelInfo));
    } catch (e) {
      emit(HotelInfoError(e.toString()));
    }
  }

  Future<void> _onRefreshHotelInfoRequested(
    RefreshHotelInfoRequested event,
    Emitter<HotelInfoState> emit,
  ) async {
    if (state is HotelInfoLoaded) {
      try {
        final hotelInfo = await _repository.getHotelInfo();
        emit(HotelInfoLoaded(hotelInfo: hotelInfo));
      } catch (e) {
        emit(HotelInfoError(e.toString()));
      }
    } else {
      add(const LoadHotelInfoRequested());
    }
  }

  Future<void> _onUpdateHotelInfoRequested(
    UpdateHotelInfoRequested event,
    Emitter<HotelInfoState> emit,
  ) async {
    try {
      final hotelInfo = await _repository.updateHotelInfo(
        name: event.name,
        description: event.description,
        address: event.address,
        phone: event.phone,
        email: event.email,
      );
      emit(HotelInfoLoaded(hotelInfo: hotelInfo));
      emit(HotelInfoOperationSuccess('更新成功'));
    } catch (e) {
      emit(HotelInfoError(e.toString()));
    }
  }
}
