import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import '../../bloc/employee/employee_bloc.dart';
import 'add_employee_dialog.dart';

class EmployeeManagementPage extends StatelessWidget {
  const EmployeeManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EmployeeBloc()..add(const LoadEmployeesRequested()),
      child: BlocListener<EmployeeBloc, EmployeeState>(
      listener: (context, state) {
        if (state is EmployeeOperationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
          context.read<EmployeeBloc>().add(const ClearEmployeeOperationSuccess());
        } else if (state is EmployeeError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('员工管理'),
          actions: [
            BlocBuilder<EmployeeBloc, EmployeeState>(
              builder: (context, state) {
                final isLoading = state is EmployeeLoading;
                return IconButton(
                  icon: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Icon(Icons.add),
                  onPressed: isLoading ? null : () => _addEmployee(context),
                  tooltip: '添加员工',
                );
              },
            ),
            BlocBuilder<EmployeeBloc, EmployeeState>(
              builder: (context, state) {
                final isLoading = state is EmployeeLoading;
                return IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: isLoading
                      ? null
                      : () {
                          context
                              .read<EmployeeBloc>()
                              .add(const RefreshEmployeesRequested());
                        },
                  tooltip: '刷新',
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<EmployeeBloc, EmployeeState>(
          builder: (context, state) {
            if (state is EmployeeLoading && state is! EmployeeLoaded) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is EmployeeError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 64, color: Colors.red),
                    const SizedBox(height: 16),
                    Text(state.message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context
                            .read<EmployeeBloc>()
                            .add(const LoadEmployeesRequested());
                      },
                      child: const Text('重试'),
                    ),
                  ],
                ),
              );
            }

            if (state is EmployeeLoaded) {
              if (state.employees.isEmpty) {
                return const Center(child: Text('暂无员工'));
              }

              return ListView.builder(
                itemCount: state.employees.length,
                itemBuilder: (context, index) {
                  final employee = state.employees[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      title: Text(employee.realName),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('用户名: ${employee.username}'),
                          Text('职位: ${employee.position}'),
                          Text('手机: ${employee.phone}'),
                          if (employee.email != null)
                            Text('邮箱: ${employee.email}'),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteEmployee(context, employee),
                      ),
                    ),
                  );
                },
              );
            }

            if (state is EmployeeInitial) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.read<EmployeeBloc>().add(const LoadEmployeesRequested());
              });
              return const Center(child: CircularProgressIndicator());
            }

            return const Center(child: Text('未知状态'));
          },
        ),
      ),
      ),
    );
  }

  Future<void> _addEmployee(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (context) => const AddEmployeeDialog(),
    );
  }

  Future<void> _deleteEmployee(BuildContext context, Employee employee) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认删除'),
        content: Text('确定要删除员工 "${employee.realName}" 吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('删除'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      context.read<EmployeeBloc>().add(DeleteEmployeeRequested(employee.id!));
    }
  }
}
