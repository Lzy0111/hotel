import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/hotel_info/hotel_info_bloc.dart';
import 'edit_hotel_info_dialog.dart';

class HotelInfoPage extends StatelessWidget {
  const HotelInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HotelInfoBloc()..add(const LoadHotelInfoRequested()),
      child: BlocListener<HotelInfoBloc, HotelInfoState>(
      listener: (context, state) {
        if (state is HotelInfoError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        } else if (state is HotelInfoOperationSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );
          context
              .read<HotelInfoBloc>()
              .add(const ClearHotelInfoOperationSuccess());
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('酒店简介'),
          actions: [
            BlocBuilder<AuthBloc, AuthState>(
              builder: (context, authState) {
                final isAdmin = authState is AuthAuthenticated &&
                    authState.userType == 'admin';
                if (!isAdmin) return const SizedBox.shrink();

                return BlocBuilder<HotelInfoBloc, HotelInfoState>(
                  builder: (context, state) {
                    final isLoading = state is HotelInfoLoading;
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
                          : const Icon(Icons.edit),
                      onPressed: isLoading ? null : () => _editHotelInfo(context),
                      tooltip: '编辑',
                    );
                  },
                );
              },
            ),
            BlocBuilder<HotelInfoBloc, HotelInfoState>(
              builder: (context, state) {
                final isLoading = state is HotelInfoLoading;
                return IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: isLoading
                      ? null
                      : () {
                          context
                              .read<HotelInfoBloc>()
                              .add(const RefreshHotelInfoRequested());
                        },
                  tooltip: '刷新',
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<HotelInfoBloc, HotelInfoState>(
          builder: (context, state) {
            if (state is HotelInfoLoading && state is! HotelInfoLoaded) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is HotelInfoError) {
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
                            .read<HotelInfoBloc>()
                            .add(const LoadHotelInfoRequested());
                      },
                      child: const Text('重试'),
                    ),
                  ],
                ),
              );
            }

            if (state is HotelInfoLoaded) {
              final hotelInfo = state.hotelInfo;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hotelInfo.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '简介',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          hotelInfo.description,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '地址',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          hotelInfo.address,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '联系电话',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          hotelInfo.phone,
                          style: const TextStyle(fontSize: 16),
                        ),
                        if (hotelInfo.email != null) ...[
                          const SizedBox(height: 16),
                          Text(
                            '邮箱',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            hotelInfo.email!,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            }

            if (state is HotelInfoInitial) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                context
                    .read<HotelInfoBloc>()
                    .add(const LoadHotelInfoRequested());
              });
              return const Center(child: CircularProgressIndicator());
            }

            return const Center(child: Text('暂无酒店信息'));
          },
        ),
      ),
      ),
    );
  }

  Future<void> _editHotelInfo(BuildContext context) async {
    final currentState = context.read<HotelInfoBloc>().state;
    if (currentState is! HotelInfoLoaded) return;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) =>
          EditHotelInfoDialog(hotelInfo: currentState.hotelInfo),
    );

    if (result == true && context.mounted) {
      context.read<HotelInfoBloc>().add(const RefreshHotelInfoRequested());
    }
  }
}
