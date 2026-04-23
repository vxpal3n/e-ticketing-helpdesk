import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/ticket_provider.dart';

class TicketDetailPage extends StatelessWidget {
  final Ticket ticket;
  const TicketDetailPage({super.key, required this.ticket});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(ticket.id)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Info Utama ---
            Text(ticket.title, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildChip(ticket.status, _getStatusColor(ticket.status)),
                const SizedBox(width: 8),
                _buildChip('Prio: ${ticket.priority}', Colors.grey.shade600),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Deskripsi:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text(ticket.description, style: const TextStyle(fontSize: 15, height: 1.5)),
            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 16),

            // --- Tracking Timeline (FR-011) ---
            const Text('Tracking Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            _buildTimelineItem(context, 'Tiket Dibuat', 'Oleh User', true, true),
            _buildTimelineItem(context, 'Sedang Ditangani', 'Oleh Helpdesk (Budi)', ticket.status == 'In Progress' || ticket.status == 'Resolved', false),
            _buildTimelineItem(context, 'Tiket Selesai', 'Menunggu konfirmasi', ticket.status == 'Resolved', false),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color),
      ),
      child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
    );
  }

  // Custom sederhana untuk Timeline Tracking
  Widget _buildTimelineItem(BuildContext context, String title, String subtitle, bool isCompleted, bool isFirst) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 16, height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted ? AppColors.primary : Colors.grey.shade300,
              ),
            ),
            if (!isCompleted || title != 'Tiket Selesai') // Jangan gambar garis setelah item terakhir
              Container(
                width: 2, height: 40,
                color: isCompleted ? AppColors.primary : Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isCompleted ? Theme.of(context).colorScheme.onSurface : Colors.grey)),
              Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Open': return AppColors.error;
      case 'In Progress': return AppColors.warning;
      case 'Resolved': return AppColors.success;
      default: return AppColors.info;
    }
  }
}