import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/room_type/room_type_bloc.dart';

class AddRoomTypeDialog extends StatefulWidget {
  const AddRoomTypeDialog({super.key});

  @override
  State<AddRoomTypeDialog> createState() => _AddRoomTypeDialogState();
}

class _AddRoomTypeDialogState extends State<AddRoomTypeDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _maxOccupancyController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _facilitiesController = TextEditingController();
  final _areaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<RoomTypeBloc, RoomTypeState>(
      listener: (context, state) {
        if (state is RoomTypeOperationSuccess) {
          Navigator.pop(context);
        } else if (state is RoomTypeError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: AlertDialog(
      title: const Text('添加客房类型'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: '类型名称',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入类型名称';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: '价格（每晚）',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入价格';
                  }
                  if (double.tryParse(value) == null) {
                    return '请输入有效的数字';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _maxOccupancyController,
                decoration: const InputDecoration(
                  labelText: '最大入住人数',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '请输入最大入住人数';
                  }
                  if (int.tryParse(value) == null) {
                    return '请输入有效的数字';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _areaController,
                decoration: const InputDecoration(
                  labelText: '面积（平方米，可选）',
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
              const SizedBox(height: 16),
              TextFormField(
                controller: _facilitiesController,
                decoration: const InputDecoration(
                  labelText: '设施（可选）',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
            ],
          ),
        ),
      ),
      actions: [
          BlocBuilder<RoomTypeBloc, RoomTypeState>(
            builder: (context, state) {
              final isLoading = state is RoomTypeLoading;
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
          BlocBuilder<RoomTypeBloc, RoomTypeState>(
            builder: (context, state) {
              final isLoading = state is RoomTypeLoading;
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
    _nameController.dispose();
    _priceController.dispose();
    _maxOccupancyController.dispose();
    _descriptionController.dispose();
    _facilitiesController.dispose();
    _areaController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

      double price;
      try {
        price = double.parse(_priceController.text);
      } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('价格必须是有效的数字')),
          );
        return;
      }

      int maxOccupancy;
      try {
        maxOccupancy = int.parse(_maxOccupancyController.text);
      } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('最大入住人数必须是有效的整数')),
          );
        return;
      }

      double? area;
      if (_areaController.text.isNotEmpty) {
        try {
          area = double.parse(_areaController.text);
        } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('面积必须是有效的数字')),
            );
          return;
        }
      }

    context.read<RoomTypeBloc>().add(
          AddRoomTypeRequested(
            name: _nameController.text,
            price: price,
            maxOccupancy: maxOccupancy,
            description: _descriptionController.text.isEmpty
            ? null
            : _descriptionController.text,
            area: area,
            facilities: _facilitiesController.text.isEmpty
                ? null
                : _facilitiesController.text,
          ),
        );
  }
}

