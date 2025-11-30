part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class CheckAuthStatusRequested extends AuthEvent {
  const CheckAuthStatusRequested();
}

class ClearAuthError extends AuthEvent {
  const ClearAuthError();
}

class LoginRequested extends AuthEvent {
  final String username;
  final String password;

  const LoginRequested({
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [username, password];
}

class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}

class RegisterRequested extends AuthEvent {
  final String username;
  final String password;
  final String realName;
  final String phone;
  final String? email;

  const RegisterRequested({
    required this.username,
    required this.password,
    required this.realName,
    required this.phone,
    this.email,
  });

  @override
  List<Object?> get props => [username, password, realName, phone, email];
}
