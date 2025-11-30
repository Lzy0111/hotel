part of 'employee_bloc.dart';

class AddEmployeeRequested extends EmployeeEvent {
  final String username;
  final String password;
  final String realName;
  final String phone;
  final String position;
  final String? email;

  const AddEmployeeRequested({
    required this.username,
    required this.password,
    required this.realName,
    required this.phone,
    required this.position,
    this.email,
  });

  @override
  List<Object?> get props =>
      [username, password, realName, phone, position, email];
}

class ClearEmployeeOperationSuccess extends EmployeeEvent {
  const ClearEmployeeOperationSuccess();
}

class DeleteEmployeeRequested extends EmployeeEvent {
  final int employeeId;

  const DeleteEmployeeRequested(this.employeeId);

  @override
  List<Object?> get props => [employeeId];
}

abstract class EmployeeEvent extends Equatable {
  const EmployeeEvent();

  @override
  List<Object?> get props => [];
}

class LoadEmployeesRequested extends EmployeeEvent {
  const LoadEmployeesRequested();
}

class RefreshEmployeesRequested extends EmployeeEvent {
  const RefreshEmployeesRequested();
}

class UpdateEmployeeRequested extends EmployeeEvent {
  final int id;
  final String? realName;
  final String? phone;
  final String? position;
  final String? email;

  const UpdateEmployeeRequested({
    required this.id,
    this.realName,
    this.phone,
    this.position,
    this.email,
  });

  @override
  List<Object?> get props => [id, realName, phone, position, email];
}
