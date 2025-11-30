import 'package:flutter/material.dart';
import '../user/user_management_page.dart';
import '../employee/employee_management_page.dart';
import '../room/room_type_management_page.dart';
import '../room/room_management_page.dart';
import '../reservation/reservation_management_page.dart';
import '../check_in/check_in_management_page.dart';
import '../hotel_info/hotel_info_page.dart';
import 'change_password_dialog.dart';

class AdminHomePage extends StatelessWidget {
  final VoidCallback onLogout;

  const AdminHomePage({super.key, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('酒店管理系统 - 管理员'),
        actions: [
          IconButton(
            icon: const Icon(Icons.lock),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const ChangePasswordDialog(),
              );
            },
            tooltip: '修改密码',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: onLogout,
            tooltip: '退出登录',
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildMenuCard(
            context,
            title: '用户管理',
            icon: Icons.people,
            color: Colors.blue,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const UserManagementPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: '员工管理',
            icon: Icons.badge,
            color: Colors.green,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EmployeeManagementPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: '客房类型管理',
            icon: Icons.category,
            color: Colors.orange,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RoomTypeManagementPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: '客房管理',
            icon: Icons.hotel,
            color: Colors.purple,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const RoomManagementPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: '预订管理',
            icon: Icons.book_online,
            color: Colors.teal,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ReservationManagementPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: '入住管理',
            icon: Icons.check_circle,
            color: Colors.indigo,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CheckInManagementPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: '酒店简介',
            icon: Icons.info,
            color: Colors.red,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HotelInfoPage(),
                ),
              );
            },
          ),
          _buildMenuCard(
            context,
            title: '修改密码',
            icon: Icons.lock,
            color: Colors.amber,
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => const ChangePasswordDialog(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

