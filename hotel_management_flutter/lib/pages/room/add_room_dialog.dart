import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import '../../bloc/room/room_bloc.dart';

class AddRoomDialog extends StatefulWidget {
  final List<RoomType> roomTypes;

  const AddRoomDialog({super.key, required this.roomTypes});

  @override
  State<AddRoomDialog> createState() => _AddRoomDialogState();
}

class _AddRoomDialogState extends State<AddRoomDialog> {
  final _formKey = GlobalKey<FormState>();
  final _roomNumberController = TextEditingController();
  final _floorController = TextEditingController();
  final _descriptionController = TextEditingController();
  int? _selectedRoomTypeId;
  String _selectedStatus = 'available';

  @override
  Widget build(BuildContext context) {
    return BlocListener<RoomBloc, RoomState>(
      listener: (context, state) {
        if (state is RoomOperationSuccess) {
          Navigator.pop(context);
        } else if (state is RoomError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: AlertDialog(
        title: const Text('添加客房'),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _roomNumberController,
                  decoration: const InputDecoration(
                    labelText: '房间号',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '请输入房间号';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<int>(
                  initialValue: _selectedRoomTypeId,
                  decoration: const InputDecoration(
                    labelText: '客房类型',
                    border: OutlineInputBorder(),
                  ),
                  items: widget.roomTypes.map((roomType) {
                    return DropdownMenuItem<int>(
                      value: roomType.id,
                      child: Text(roomType.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedRoomTypeId = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return '请选择客房类型';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _selectedStatus,
                  decoration: const InputDecoration(
                    labelText: '状态',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'available',
                      child: Text('可用'),
                    ),
                    DropdownMenuItem(
                      value: 'occupied',
                      child: Text('已入住'),
                    ),
                    DropdownMenuItem(
                      value: 'maintenance',
                      child: Text('维护中'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedStatus = value!;
                    });
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _floorController,
                  decoration: const InputDecoration(
                    labelText: '楼层（可选）',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: '描述（可选）',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
        actions: [
          BlocBuilder<RoomBloc, RoomState>(
            builder: (context, state) {
              final isLoading = state is RoomLoading;
              return TextButton(
                onPressed: isLoading
                    ? null
                    : () {
                        Navigator.pop(context);
                      },
                child: const Text('取消'),
              );
            },
          ),
          BlocBuilder<RoomBloc, RoomState>(
            builder: (context, state) {
              final isLoading = state is RoomLoading;
              return ElevatedButton(
                onPressed: isLoading ? null : _submit,
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('添加'),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _roomNumberController.dispose();
    _floorController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedRoomTypeId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请选择客房类型')),
      );
      return;
    }

    int? floor;
    if (_floorController.text.isNotEmpty) {
      try {
        floor = int.parse(_floorController.text);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('楼层必须是有效的数字')),
        );
        return;
      }
    }

    context.read<RoomBloc>().add(
          AddRoomRequested(
            roomNumber: _roomNumberController.text,
            roomTypeId: _selectedRoomTypeId!,
            status: _selectedStatus,
            floor: floor,
            description: _descriptionController.text.isEmpty
                ? null
                : _descriptionController.text,
          ),
        );
  }
}

