part of 'user_bloc.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

class LoadUsersRequested extends UserEvent {
  const LoadUsersRequested();
}

class RefreshUsersRequested extends UserEvent {
  const RefreshUsersRequested();
}

class UpdateUserRequested extends UserEvent {
  final int id;
  final String? realName;
  final String? phone;
  final String? email;

  const UpdateUserRequested({
    required this.id,
    this.realName,
    this.phone,
    this.email,
  });

  @override
  List<Object?> get props => [id, realName, phone, email];
}

class DeleteUserRequested extends UserEvent {
  final int userId;

  const DeleteUserRequested(this.userId);

  @override
  List<Object?> get props => [userId];
}

class ClearUserOperationSuccess extends UserEvent {
  const ClearUserOperationSuccess();
}

