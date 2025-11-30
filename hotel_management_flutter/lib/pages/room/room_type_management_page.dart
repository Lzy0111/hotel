import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import '../../bloc/room_type/room_type_bloc.dart';
import 'add_room_type_dialog.dart';

class RoomTypeManagementPage extends StatelessWidget {
  const RoomTypeManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RoomTypeBloc()..add(const LoadRoomTypesRequested()),
      child: BlocListener<RoomTypeBloc, RoomTypeState>(
      listener: (context, state) {
        if (state is RoomTypeOperationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
          context
              .read<RoomTypeBloc>()
              .add(const ClearRoomTypeOperationSuccess());
        } else if (state is RoomTypeError) {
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
          title: const Text('客房类型管理'),
          actions: [
            BlocBuilder<RoomTypeBloc, RoomTypeState>(
              builder: (context, state) {
                final isLoading = state is RoomTypeLoading;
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
                  onPressed: isLoading ? null : () => _addRoomType(context),
                  tooltip: '添加类型',
                );
              },
            ),
            BlocBuilder<RoomTypeBloc, RoomTypeState>(
              builder: (context, state) {
                final isLoading = state is RoomTypeLoading;
                return IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: isLoading
                      ? null
                      : () {
                          context
                              .read<RoomTypeBloc>()
                              .add(const RefreshRoomTypesRequested());
                        },
                  tooltip: '刷新',
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<RoomTypeBloc, RoomTypeState>(
          builder: (context, state) {
            if (state is RoomTypeLoading && state is! RoomTypeLoaded) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is RoomTypeError) {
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
                            .read<RoomTypeBloc>()
                            .add(const LoadRoomTypesRequested());
                      },
                      child: const Text('重试'),
                    ),
                  ],
                ),
              );
            }

            if (state is RoomTypeLoaded) {
              if (state.roomTypes.isEmpty) {
                return const Center(child: Text('暂无客房类型'));
              }

              return ListView.builder(
                itemCount: state.roomTypes.length,
                itemBuilder: (context, index) {
                  final roomType = state.roomTypes[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      title: Text(roomType.name),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('价格: ¥${roomType.price.toStringAsFixed(2)}/晚'),
                          Text('最大入住人数: ${roomType.maxOccupancy}人'),
                          if (roomType.description != null)
                            Text('描述: ${roomType.description}'),
                          if (roomType.facilities != null)
                            Text('设施: ${roomType.facilities}'),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteRoomType(context, roomType),
                      ),
                    ),
                  );
                },
              );
            }

            if (state is RoomTypeInitial) {
              context.read<RoomTypeBloc>().add(const LoadRoomTypesRequested());
              return const Center(child: CircularProgressIndicator());
            }

            return const Center(child: Text('未知状态'));
          },
        ),
      ),
      ),
    );
  }

  Future<void> _addRoomType(BuildContext context) async {
    await showDialog<RoomType>(
      context: context,
      builder: (context) => const AddRoomTypeDialog(),
    );
  }

  Future<void> _deleteRoomType(BuildContext context, RoomType roomType) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认删除'),
        content: Text('确定要删除客房类型 "${roomType.name}" 吗？'),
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
      context.read<RoomTypeBloc>().add(DeleteRoomTypeRequested(roomType.id!));
    }
  }
}
