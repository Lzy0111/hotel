import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';

import '../../bloc/hotel_info/hotel_info_bloc.dart';

class EditHotelInfoDialog extends StatefulWidget {
  final HotelInfo hotelInfo;

  const EditHotelInfoDialog({super.key, required this.hotelInfo});

  @override
  State<EditHotelInfoDialog> createState() => _EditHotelInfoDialogState();
}

class _EditHotelInfoDialogState extends State<EditHotelInfoDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.hotelInfo.name;
    _descriptionController.text = widget.hotelInfo.description;
    _addressController.text = widget.hotelInfo.address;
    _phoneController.text = widget.hotelInfo.phone;
    _emailController.text = widget.hotelInfo.email ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<HotelInfoBloc, HotelInfoState>(
      listener: (context, state) {
        if (state is HotelInfoOperationSuccess) {
          Navigator.pop(context, true);
        } else if (state is HotelInfoError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: AlertDialog(
        title: const Text('编辑酒店信息'),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: '酒店名称',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '请输入酒店名称';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: '简介',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '请输入简介';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: '地址',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '请输入地址';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(
                    labelText: '联系电话',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '请输入联系电话';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: '邮箱（可选）',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          BlocBuilder<HotelInfoBloc, HotelInfoState>(
            builder: (context, state) {
              final isLoading = state is HotelInfoLoading;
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
          BlocBuilder<HotelInfoBloc, HotelInfoState>(
            builder: (context, state) {
              final isLoading = state is HotelInfoLoading;
              return ElevatedButton(
                onPressed: isLoading ? null : _submit,
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('保存'),
              );
            },
          ),
        ],
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    context.read<HotelInfoBloc>().add(
          UpdateHotelInfoRequested(
            name: _nameController.text,
            description: _descriptionController.text,
            address: _addressController.text,
            phone: _phoneController.text,
            email: _emailController.text.isEmpty
                ? null
                : _emailController.text,
          ),
        );
  }
}

