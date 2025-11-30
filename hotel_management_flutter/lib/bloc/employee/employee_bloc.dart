import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import 'employee_repository.dart';

part 'employee_event.dart';
part 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  final EmployeeRepository _employeeRepository;

  EmployeeBloc({
    EmployeeRepository? employeeRepository,
  })  : _employeeRepository = employeeRepository ?? EmployeeRepository(),
        super(const EmployeeInitial()) {
    on<LoadEmployeesRequested>(_onLoadEmployeesRequested);
    on<RefreshEmployeesRequested>(_onRefreshEmployeesRequested);
    on<AddEmployeeRequested>(_onAddEmployeeRequested);
    on<UpdateEmployeeRequested>(_onUpdateEmployeeRequested);
    on<DeleteEmployeeRequested>(_onDeleteEmployeeRequested);
    on<ClearEmployeeOperationSuccess>(_onClearEmployeeOperationSuccess);
  }

  Future<void> _onAddEmployeeRequested(
    AddEmployeeRequested event,
    Emitter<EmployeeState> emit,
  ) async {
    try {
      await _employeeRepository.createEmployee(
        username: event.username,
        password: event.password,
        realName: event.realName,
        phone: event.phone,
        position: event.position,
        email: event.email,
      );

      final employees = await _employeeRepository.getAllEmployees();
      emit(EmployeeLoaded(employees: employees));
      emit(const EmployeeOperationSuccess('添加员工成功'));
    } catch (e) {
      emit(EmployeeError(e.toString()));
    }
  }

  void _onClearEmployeeOperationSuccess(
    ClearEmployeeOperationSuccess event,
    Emitter<EmployeeState> emit,
  ) {
    if (state is EmployeeOperationSuccess) {
      add(const LoadEmployeesRequested());
    }
  }

  Future<void> _onDeleteEmployeeRequested(
    DeleteEmployeeRequested event,
    Emitter<EmployeeState> emit,
  ) async {
    try {
      await _employeeRepository.deleteEmployee(event.employeeId);

      final employees = await _employeeRepository.getAllEmployees();
      emit(EmployeeLoaded(employees: employees));
      emit(const EmployeeOperationSuccess('删除员工成功'));
    } catch (e) {
      emit(EmployeeError(e.toString()));
    }
  }

  Future<void> _onLoadEmployeesRequested(
    LoadEmployeesRequested event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(const EmployeeLoading());

    try {
      final employees = await _employeeRepository.getAllEmployees();
      emit(EmployeeLoaded(employees: employees));
    } catch (e) {
      emit(EmployeeError(e.toString()));
    }
  }

  Future<void> _onRefreshEmployeesRequested(
    RefreshEmployeesRequested event,
    Emitter<EmployeeState> emit,
  ) async {
    if (state is EmployeeLoaded) {
      try {
        final employees = await _employeeRepository.getAllEmployees();
        emit(EmployeeLoaded(employees: employees));
      } catch (e) {
      }
    } else {
      add(const LoadEmployeesRequested());
    }
  }

  Future<void> _onUpdateEmployeeRequested(
    UpdateEmployeeRequested event,
    Emitter<EmployeeState> emit,
  ) async {
    try {
      await _employeeRepository.updateEmployee(
        id: event.id,
        realName: event.realName,
        phone: event.phone,
        position: event.position,
        email: event.email,
      );

      final employees = await _employeeRepository.getAllEmployees();
      emit(EmployeeLoaded(employees: employees));
      emit(const EmployeeOperationSuccess('更新员工成功'));
    } catch (e) {
      emit(EmployeeError(e.toString()));
    }
  }
}
