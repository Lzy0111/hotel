import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';
import 'package:intl/intl.dart';

import '../../bloc/reservation/reservation_bloc.dart';

class MyReservationPage extends StatelessWidget {
  const MyReservationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReservationBloc()..add(const LoadMyReservationsRequested()),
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
          title: const Text('我的预订'),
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
                              .add(const LoadMyReservationsRequested());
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
                            .add(const LoadMyReservationsRequested());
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
                      title: Text('房间ID: ${reservation.roomId}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              '入住: ${DateFormat('yyyy年MM月dd日', 'zh_CN').format(reservation.checkInDate)}'),
                          Text(
                              '退房: ${DateFormat('yyyy年MM月dd日', 'zh_CN').format(reservation.checkOutDate)}'),
                          Text(
                              '总价: ¥${reservation.totalPrice.toStringAsFixed(2)}'),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _getStatusColor(reservation.status),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              _getStatusText(reservation.status),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      trailing: reservation.status != 'cancelled' &&
                              reservation.status != 'completed'
                          ? IconButton(
                              icon: const Icon(Icons.cancel, color: Colors.red),
                              onPressed: () =>
                                  _cancelReservation(context, reservation),
                              tooltip: '取消预订',
                            )
                          : null,
                    ),
                  );
                },
              );
            }

            if (state is ReservationInitial) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context
                    .read<ReservationBloc>()
                    .add(const LoadMyReservationsRequested());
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'confirmed':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      case 'completed':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  Future<void> _cancelReservation(
      BuildContext context, Reservation reservation) async {
    if (reservation.status == 'cancelled' ||
        reservation.status == 'completed') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('该预订无法取消')),
      );
      return;
    }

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
}
