import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import 'user_repository.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository _repository;

  UserBloc({
    UserRepository? repository,
  })  : _repository = repository ?? UserRepository(),
        super(const UserInitial()) {
    on<LoadUsersRequested>(_onLoadUsersRequested);
    on<RefreshUsersRequested>(_onRefreshUsersRequested);
    on<UpdateUserRequested>(_onUpdateUserRequested);
    on<DeleteUserRequested>(_onDeleteUserRequested);
    on<ClearUserOperationSuccess>(_onClearUserOperationSuccess);
  }

  void _onClearUserOperationSuccess(
    ClearUserOperationSuccess event,
    Emitter<UserState> emit,
  ) {
    if (state is UserOperationSuccess) {
      add(const LoadUsersRequested());
    }
  }

  Future<void> _onDeleteUserRequested(
    DeleteUserRequested event,
    Emitter<UserState> emit,
  ) async {
    try {
      await _repository.deleteUser(event.userId);

      final users = await _repository.getAllUsers();
      emit(UserLoaded(users: users));
      emit(const UserOperationSuccess('删除用户成功'));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onLoadUsersRequested(
    LoadUsersRequested event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());

    try {
      final users = await _repository.getAllUsers();
      emit(UserLoaded(users: users));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onRefreshUsersRequested(
    RefreshUsersRequested event,
    Emitter<UserState> emit,
  ) async {
    if (state is UserLoaded) {
      try {
        final users = await _repository.getAllUsers();
        emit(UserLoaded(users: users));
      } catch (e) {
        emit(UserError(e.toString()));
      }
    } else {
      add(const LoadUsersRequested());
    }
  }

  Future<void> _onUpdateUserRequested(
    UpdateUserRequested event,
    Emitter<UserState> emit,
  ) async {
    try {
      await _repository.updateUser(
        id: event.id,
        realName: event.realName,
        phone: event.phone,
        email: event.email,
      );

      final users = await _repository.getAllUsers();
      emit(UserLoaded(users: users));
      emit(const UserOperationSuccess('更新用户信息成功'));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}
