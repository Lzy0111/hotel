import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';
import 'package:intl/intl.dart';

import '../../bloc/reservation/reservation_bloc.dart';

class ReservationManagementPage extends StatelessWidget {
  const ReservationManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReservationBloc()..add(const LoadReservationsRequested()),
      child: BlocListener<ReservationBloc, ReservationState>(
      listener: (context, state) {
        if (state is ReservationOperationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
          context
              .read<ReservationBloc>()
              .add(const ClearReservationOperationSuccess());
        } else if (state is ReservationError) {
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
          title: const Text('预订管理'),
          actions: [
            BlocBuilder<ReservationBloc, ReservationState>(
              builder: (context, state) {
                final isLoading = state is ReservationLoading;
                return IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: isLoading
                      ? null
                      : () {
                          context
                              .read<ReservationBloc>()
                              .add(const RefreshReservationsRequested());
                        },
                  tooltip: '刷新',
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<ReservationBloc, ReservationState>(
          builder: (context, state) {
            if (state is ReservationLoading && state is! ReservationLoaded) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ReservationError) {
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
                            .read<ReservationBloc>()
                            .add(const LoadReservationsRequested());
                      },
                      child: const Text('重试'),
                    ),
                  ],
                ),
              );
            }

            if (state is ReservationLoaded) {
              if (state.reservations.isEmpty) {
                return const Center(child: Text('暂无预订'));
              }

              return ListView.builder(
                itemCount: state.reservations.length,
                itemBuilder: (context, index) {
                  final reservation = state.reservations[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      title: Text('客人: ${reservation.guestName}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('手机: ${reservation.guestPhone}'),
                          Text(
                              '入住: ${DateFormat('yyyy年MM月dd日', 'zh_CN').format(reservation.checkInDate)}'),
                          Text(
                              '退房: ${DateFormat('yyyy年MM月dd日', 'zh_CN').format(reservation.checkOutDate)}'),
                          Text(
                              '总价: ¥${reservation.totalPrice.toStringAsFixed(2)}'),
                          Text('状态: ${_getStatusText(reservation.status)}'),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (reservation.status == 'pending')
                            IconButton(
                              icon:
                                  const Icon(Icons.check, color: Colors.green),
                              onPressed: () =>
                                  _confirmReservation(context, reservation),
                              tooltip: '确认',
                            ),
                          if (reservation.status != 'cancelled' &&
                              reservation.status != 'completed')
                            IconButton(
                              icon: const Icon(Icons.cancel, color: Colors.red),
                              onPressed: () =>
                                  _cancelReservation(context, reservation),
                              tooltip: '取消',
                            ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }

            if (state is ReservationInitial) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context
                    .read<ReservationBloc>()
                    .add(const LoadReservationsRequested());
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

  Future<void> _cancelReservation(
      BuildContext context, Reservation reservation) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认取消'),
        content: const Text('确定要取消此预订吗？'),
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

    if (confirm == true) {
      context
          .read<ReservationBloc>()
          .add(CancelReservationRequested(reservation.id!));
    }
  }

  Future<void> _confirmReservation(
      BuildContext context, Reservation reservation) async {
    context
        .read<ReservationBloc>()
        .add(ConfirmReservationRequested(reservation.id!));
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'pending':
        return '待确认';
      case 'confirmed':
        return '已确认';
      case 'cancelled':
        return '已取消';
      case 'completed':
        return '已完成';
      default:
        return status;
    }
  }
}
