import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';
import 'package:intl/intl.dart';

import '../../bloc/check_in/check_in_bloc.dart';

class CheckInManagementPage extends StatelessWidget {
  const CheckInManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CheckInBloc()..add(const LoadCheckInsRequested()),
      child: BlocListener<CheckInBloc, CheckInState>(
      listener: (context, state) {
        if (state is CheckInOperationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
          context.read<CheckInBloc>().add(const ClearCheckInOperationSuccess());
        } else if (state is CheckInError) {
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
          title: const Text('入住管理'),
          actions: [
            BlocBuilder<CheckInBloc, CheckInState>(
              builder: (context, state) {
                final isLoading = state is CheckInLoading;
                return IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: isLoading
                      ? null
                      : () {
                          context
                              .read<CheckInBloc>()
                              .add(const RefreshCheckInsRequested());
                        },
                  tooltip: '刷新',
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<CheckInBloc, CheckInState>(
          builder: (context, state) {
            if (state is CheckInLoading && state is! CheckInLoaded) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is CheckInError) {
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
                            .read<CheckInBloc>()
                            .add(const LoadCheckInsRequested());
                      },
                      child: const Text('重试'),
                    ),
                  ],
                ),
              );
            }

            if (state is CheckInLoaded) {
              if (state.checkIns.isEmpty) {
                return const Center(child: Text('暂无入住记录'));
              }

              return ListView.builder(
                itemCount: state.checkIns.length,
                itemBuilder: (context, index) {
                  final checkIn = state.checkIns[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      title: Text('房间ID: ${checkIn.roomId}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              '入住时间: ${DateFormat('yyyy年MM月dd日 HH:mm', 'zh_CN').format(checkIn.checkInTime)}'),
                          if (checkIn.checkOutTime != null)
                            Text(
                                '退房时间: ${DateFormat('yyyy年MM月dd日 HH:mm', 'zh_CN').format(checkIn.checkOutTime!)}'),
                          Text('实际入住人数: ${checkIn.actualGuests}人'),
                          Text('状态: ${_getStatusText(checkIn.status)}'),
                        ],
                      ),
                      trailing: checkIn.status == 'checked_in'
                          ? IconButton(
                              icon: const Icon(Icons.exit_to_app,
                                  color: Colors.orange),
                              onPressed: () => _checkOut(context, checkIn),
                              tooltip: '退房',
                            )
                          : null,
                    ),
                  );
                },
              );
            }

            if (state is CheckInInitial) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context.read<CheckInBloc>().add(const LoadCheckInsRequested());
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

  Future<void> _checkOut(BuildContext context, CheckIn checkIn) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认退房'),
        content: const Text('确定要办理退房吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('确定'),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      context.read<CheckInBloc>().add(CheckOutRequested(checkIn.id!));
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'checked_in':
        return '已入住';
      case 'checked_out':
        return '已退房';
      default:
        return status;
    }
  }
}
