import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hotel_management_client/hotel_management_client.dart';
import 'package:intl/intl.dart';

import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/reservation/reservation_bloc.dart';

class CreateReservationDialog extends StatefulWidget {
  final Room room;
  final RoomType roomType;

  const CreateReservationDialog({
    super.key,
    required this.room,
    required this.roomType,
  });

  @override
  State<CreateReservationDialog> createState() =>
      _CreateReservationDialogState();
}

class _CreateReservationDialogState extends State<CreateReservationDialog> {
  final _formKey = GlobalKey<FormState>();
  final _guestNameController = TextEditingController();
  final _guestPhoneController = TextEditingController();
  final _notesController = TextEditingController();
  DateTime? _checkInDate;
  DateTime? _checkOutDate;

  @override
  void dispose() {
    _guestNameController.dispose();
    _guestPhoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectCheckInDate() async {
    final picked = await showDatePicker(
      context: context,
      locale: const Locale('zh', 'CN'),
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _checkInDate = picked;
        if (_checkOutDate != null && _checkOutDate!.isBefore(picked)) {
          _checkOutDate = null;
        }
      });
    }
  }

  Future<void> _selectCheckOutDate() async {
    if (_checkInDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请先选择入住日期')),
      );
      return;
    }

    final picked = await showDatePicker(
      context: context,
      locale: const Locale('zh', 'CN'),
      initialDate: _checkInDate!.add(const Duration(days: 1)),
      firstDate: _checkInDate!.add(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _checkOutDate = picked;
      });
    }
  }

  double _calculateTotalPrice() {
    if (_checkInDate == null || _checkOutDate == null) {
      return 0.0;
    }
    final days = _checkOutDate!.difference(_checkInDate!).inDays;
    return widget.roomType.price * days;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_checkInDate == null || _checkOutDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('请选择入住和退房日期')),
      );
      return;
    }

    final authState = context.read<AuthBloc>().state;
    int? userId;
    if (authState is AuthAuthenticated) {
      userId = authState.userId;
    }

    context.read<ReservationBloc>().add(
          CreateReservationRequested(
            roomId: widget.room.id!,
            checkInDate: _checkInDate!,
            checkOutDate: _checkOutDate!,
            guestName: _guestNameController.text,
            guestPhone: _guestPhoneController.text,
            userId: userId,
            notes: _notesController.text.isEmpty
                ? null
                : _notesController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReservationBloc, ReservationState>(
      listener: (context, state) {
        if (state is ReservationOperationSuccess) {
          Navigator.pop(context, true);
        } else if (state is ReservationError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: AlertDialog(
        title: Text('预订 ${widget.room.roomNumber}'),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('类型: ${widget.roomType.name}'),
                Text('价格: ¥${widget.roomType.price.toStringAsFixed(2)}/晚'),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _guestNameController,
                  decoration: const InputDecoration(
                    labelText: '客人姓名',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '请输入客人姓名';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _guestPhoneController,
                  decoration: const InputDecoration(
                    labelText: '手机号',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '请输入手机号';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                ListTile(
                  title: const Text('入住日期'),
                  subtitle: Text(_checkInDate == null
                      ? '请选择'
                      : DateFormat('yyyy年MM月dd日', 'zh_CN')
                          .format(_checkInDate!)),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: _selectCheckInDate,
                ),
                ListTile(
                  title: const Text('退房日期'),
                  subtitle: Text(_checkOutDate == null
                      ? '请选择'
                      : DateFormat('yyyy年MM月dd日', 'zh_CN')
                          .format(_checkOutDate!)),
                  trailing: const Icon(Icons.calendar_today),
                  onTap: _selectCheckOutDate,
                ),
                if (_checkInDate != null && _checkOutDate != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    '总价: ¥${_calculateTotalPrice().toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                TextFormField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    labelText: '备注（可选）',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
        actions: [
          BlocBuilder<ReservationBloc, ReservationState>(
            builder: (context, state) {
              final isLoading = state is ReservationLoading;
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
          BlocBuilder<ReservationBloc, ReservationState>(
            builder: (context, state) {
              final isLoading = state is ReservationLoading;
              return ElevatedButton(
                onPressed: isLoading ? null : _submit,
                child: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('预订'),
              );
            },
          ),
        ],
      ),
    );
  }
}

