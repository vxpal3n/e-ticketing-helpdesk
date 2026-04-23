import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../ticket/presentation/providers/ticket_provider.dart';

class AdminManageTicketPage extends ConsumerWidget {
  const AdminManageTicketPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketState = ref.watch(ticketProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Tiket (Admin)', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ticketState.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (tickets) {
          // Admin fokus pada tiket yang belum selesai
          final activeTickets = tickets.where((t) => t.status != 'Resolved').toList();

          if (activeTickets.isEmpty) {
            return const Center(child: Text('Semua tiket sudah terselesaikan! 🎉'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: activeTickets.length,
            itemBuilder: (context, index) {
              final ticket = activeTickets[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(ticket.id, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                          Chip(
                            label: Text(ticket.status, style: const TextStyle(fontSize: 10)),
                            backgroundColor: ticket.status == 'Open' ? AppColors.error.withOpacity(0.1) : AppColors.warning.withOpacity(0.1),
                            side: BorderSide.none,
                          )
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(ticket.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 16),
                      const Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Ubah Status:', style: TextStyle(fontWeight: FontWeight.w600)),
                          DropdownButton<String>(
                            value: ticket.status,
                            items: ['Open', 'In Progress', 'Resolved'].map((String value) {
                              return DropdownMenuItem<String>(value: value, child: Text(value));
                            }).toList(),
                            onChanged: (newValue) {
                              if (newValue != null) {
                                ref.read(ticketProvider.notifier).updateTicketStatus(ticket.id, newValue);
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Status ${ticket.id} diubah ke $newValue')));
                              }
                            },
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}