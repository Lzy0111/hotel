import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _repository;

  AuthBloc({AuthRepository? repository})
      : _repository = repository ?? AuthRepository(),
        super(const AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<RegisterRequested>(_onRegisterRequested);
    on<LogoutRequested>(_onLogoutRequested);
    on<CheckAuthStatusRequested>(_onCheckAuthStatusRequested);
    on<ClearAuthError>(_onClearAuthError);
  }

  Future<void> _onCheckAuthStatusRequested(
    CheckAuthStatusRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    try {
      final isLoggedIn = await _repository.isLoggedIn();

      if (isLoggedIn) {
        final userType = await _repository.getUserType();
        final userId = await _repository.getUserId();

        if (userType != null && userId != null) {
          emit(AuthAuthenticated(
            userType: userType,
            userId: userId,
          ));
        } else {
          emit(const AuthUnauthenticated());
        }
      } else {
        emit(const AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthError('检查登录状态失败: $e'));
    }
  }

  void _onClearAuthError(
    ClearAuthError event,
    Emitter<AuthState> emit,
  ) {
    if (state is AuthError) {
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    try {
      final result = await _repository.login(
        username: event.username,
        password: event.password,
      );

      if (result.success) {
        if (result.userType != null && result.userId != null) {
          emit(AuthAuthenticated(
            userType: result.userType!,
            userId: result.userId!,
          ));
        } else {
          emit(const AuthError('登录成功但缺少用户信息'));
        }
      } else {
        emit(AuthError(
          result.message.isNotEmpty ? result.message : '用户名或密码错误',
        ));
      }
    } catch (e) {
      emit(AuthError('登录失败: $e'));
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await _repository.logout();
      emit(const AuthUnauthenticated());
    } catch (e) {
      emit(AuthError('登出失败: $e'));
    }
  }

  Future<void> _onRegisterRequested(
    RegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    try {
      final result = await _repository.register(
        username: event.username,
        password: event.password,
        realName: event.realName,
        phone: event.phone,
        email: event.email,
      );

      if (result.success) {
        if (result.userType != null && result.userId != null) {
          emit(AuthAuthenticated(
            userType: result.userType!,
            userId: result.userId!,
          ));
        } else {
          emit(const AuthError('注册成功但自动登录失败，请手动登录'));
        }
      } else {
        emit(AuthError(
          result.message.isNotEmpty ? result.message : '注册失败',
        ));
      }
    } catch (e) {
      emit(AuthError('注册失败: $e'));
    }
  }
}
