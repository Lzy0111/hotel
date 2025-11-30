import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import '../../bloc/room/room_bloc.dart';
import '../reservation/create_reservation_dialog.dart';

class RoomListPage extends StatelessWidget {
  const RoomListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<RoomBloc, RoomState>(
      listener: (context, state) {
        if (state is RoomError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: BlocBuilder<RoomBloc, RoomState>(
        builder: (context, state) {
          if (state is RoomInitial) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.read<RoomBloc>().add(const LoadRoomsRequested());
            });
          }

          return Scaffold(
            appBar: AppBar(
              title: const Text('酒店客房'),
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
                          : const Icon(Icons.refresh),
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
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Future<void> _bookRoom(
    BuildContext context,
    Room room,
    RoomType? roomType,
  ) async {
    if (roomType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('无法获取房间类型信息'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final result = await showDialog<bool>(
      context: context,
      builder: (context) =>
          CreateReservationDialog(room: room, roomType: roomType),
    );

    if (result == true) {
      context.read<RoomBloc>().add(const RefreshRoomsRequested());
    }
  }

  Widget _buildBody(BuildContext context, RoomState state) {
    if (state is RoomLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is RoomLoaded) {
      final availableRooms =
          state.rooms.where((r) => r.status == 'available').toList();

      if (availableRooms.isEmpty) {
        return const Center(child: Text('暂无可用客房'));
      }

      return ListView.builder(
        itemCount: availableRooms.length,
        itemBuilder: (context, index) {
          final room = availableRooms[index];
          final roomType = _getRoomType(room.roomTypeId, state.roomTypes);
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
                  if (roomType != null) ...[
                    Text('类型: ${roomType.name}'),
                    Text('价格: ¥${roomType.price.toStringAsFixed(2)}/晚'),
                    Text('最大入住: ${roomType.maxOccupancy}人'),
                  ],
                  if (room.floor != null) Text('楼层: ${room.floor}层'),
                  if (room.description != null) Text('描述: ${room.description}'),
                ],
              ),
              trailing: ElevatedButton(
                onPressed: () => _bookRoom(context, room, roomType),
                child: const Text('预订'),
              ),
            ),
          );
        },
      );
    }

    if (state is RoomError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('加载失败: ${state.message}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<RoomBloc>().add(const LoadRoomsRequested());
              },
              child: const Text('重试'),
            ),
          ],
        ),
      );
    }

    return const Center(child: CircularProgressIndicator());
  }

  RoomType? _getRoomType(int roomTypeId, List<RoomType> roomTypes) {
    try {
      return roomTypes.firstWhere((rt) => rt.id == roomTypeId);
    } catch (e) {
      return null;
    }
  }
}
