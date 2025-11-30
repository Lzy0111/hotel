import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import '../../bloc/room/room_bloc.dart';
import 'add_room_dialog.dart';

class RoomManagementPage extends StatelessWidget {
  const RoomManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RoomBloc()..add(const LoadRoomsRequested()),
      child: BlocListener<RoomBloc, RoomState>(
      listener: (context, state) {
        if (state is RoomOperationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
          context.read<RoomBloc>().add(const ClearRoomOperationSuccess());
        } else if (state is RoomError) {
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
          title: const Text('客房管理'),
          actions: [
            BlocBuilder<RoomBloc, RoomState>(
              builder: (context, state) {
                final isLoading = state is RoomLoading;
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
                  onPressed: isLoading ? null : () => _addRoom(context),
                  tooltip: '添加客房',
                );
              },
            ),
            BlocBuilder<RoomBloc, RoomState>(
              builder: (context, state) {
                final isLoading = state is RoomLoading;
                return IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: isLoading
                      ? null
                      : () {
                          context
                              .read<RoomBloc>()
                              .add(const RefreshRoomsRequested());
                        },
                  tooltip: '刷新',
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<RoomBloc, RoomState>(
          builder: (context, state) {
            if (state is RoomLoading && state is! RoomLoaded) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is RoomError) {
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
                            .read<RoomBloc>()
                            .add(const LoadRoomsRequested());
                      },
                      child: const Text('重试'),
                    ),
                  ],
                ),
              );
            }

            if (state is RoomLoaded) {
              if (state.rooms.isEmpty) {
                return const Center(child: Text('暂无客房'));
              }

              return ListView.builder(
                itemCount: state.rooms.length,
                itemBuilder: (context, index) {
                  final room = state.rooms[index];
                  final roomType =
                      _getRoomType(room.roomTypeId, state.roomTypes);
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      title: Text('房间号: ${room.roomNumber}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (roomType != null) Text('类型: ${roomType.name}'),
                          if (room.floor != null) Text('楼层: ${room.floor}层'),
                          Row(
                            children: [
                              const Text('状态: '),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: _getStatusColor(room.status),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  _getStatusText(room.status),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (room.description != null)
                            Text('描述: ${room.description}'),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteRoom(context, room),
                      ),
                    ),
                  );
                },
              );
            }

            if (state is RoomInitial) {
              context.read<RoomBloc>().add(const LoadRoomsRequested());
              return const Center(child: CircularProgressIndicator());
            }

            return const Center(child: Text('未知状态'));
          },
        ),
      ),
      ),
    );
  }

  Future<void> _addRoom(BuildContext context) async {
    final currentState = context.read<RoomBloc>().state;
    List<RoomType> roomTypes = [];

    if (currentState is RoomLoaded) {
      roomTypes = currentState.roomTypes;
    } else {
      context.read<RoomBloc>().add(const LoadRoomsRequested());
      await Future.delayed(const Duration(milliseconds: 500));
      final newState = context.read<RoomBloc>().state;
      if (newState is RoomLoaded) {
        roomTypes = newState.roomTypes;
      }
    }

    if (roomTypes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请先添加房间类型')),
      );
      return;
    }

    await showDialog<Room>(
      context: context,
      builder: (context) => AddRoomDialog(roomTypes: roomTypes),
    );
  }

  Future<void> _deleteRoom(BuildContext context, Room room) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认删除'),
        content: Text('确定要删除客房 "${room.roomNumber}" 吗？'),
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
      context.read<RoomBloc>().add(DeleteRoomRequested(room.id!));
    }
  }

  RoomType? _getRoomType(int roomTypeId, List<RoomType> roomTypes) {
    try {
      return roomTypes.firstWhere((rt) => rt.id == roomTypeId);
    } catch (e) {
      return null;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'available':
        return Colors.green;
      case 'occupied':
        return Colors.red;
      case 'maintenance':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'available':
        return '可用';
      case 'occupied':
        return '已入住';
      case 'maintenance':
        return '维护中';
      default:
        return status;
    }
  }
}
