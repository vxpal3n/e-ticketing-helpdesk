import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Tandai Semua Dibaca'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _buildNotificationItem(
            context,
            'Tiket Terpecahkan!',
            'Tiket TKT-003 (Printer Error) telah ditandai sebagai Resolved.',
            'Baru saja',
            Icons.check_circle,
            AppColors.success,
            isUnread: true,
          ),
          _buildNotificationItem(
            context,
            'Status Berubah',
            'Tiket TKT-002 sedang ditangani oleh Tim IT.',
            '2 Jam yang lalu',
            Icons.pending_actions,
            AppColors.warning,
            isUnread: true,
          ),
          _buildNotificationItem(
            context,
            'Pesan Baru',
            'Admin meninggalkan pesan pada tiket TKT-001.',
            'Kemarin',
            Icons.chat_bubble_outline,
            AppColors.info,
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(BuildContext context, String title, String body, String time, IconData icon, Color color, {required bool isUnread}) {
    return Container(
      color: isUnread ? color.withOpacity(0.05) : Colors.transparent,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        leading: Stack(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color),
            ),
            if (isUnread)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 10, height: 10,
                  decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
        title: Text(title, style: TextStyle(fontWeight: isUnread ? FontWeight.bold : FontWeight.normal)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(body),
            const SizedBox(height: 8),
            Text(time, style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5))),
          ],
        ),
        onTap: () {},
      ),
    );
  }
}