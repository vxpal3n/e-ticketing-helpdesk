import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/ticket_provider.dart';
import 'create_ticket_page.dart';
import 'ticket_detail_page.dart';

class TicketListPage extends ConsumerWidget {
  const TicketListPage({super.key});

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Open': return AppColors.error;
      case 'In Progress': return AppColors.warning;
      case 'Resolved': return AppColors.success;
      default: return AppColors.info;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticketState = ref.watch(ticketProvider);

    return DefaultTabController(
      length: 4, // Semua, Open, In Progress, Resolved
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Daftar Tiket', style: TextStyle(fontWeight: FontWeight.bold)),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Semua'),
              Tab(text: 'Open'),
              Tab(text: 'In Progress'),
              Tab(text: 'Resolved'),
            ],
          ),
        ),
        body: ticketState.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(child: Text('Error: $err')),
          data: (tickets) {
            return TabBarView(
              children: [
                _buildTicketList(tickets, 'All'),
                _buildTicketList(tickets.where((t) => t.status == 'Open').toList(), 'Open'),
                _buildTicketList(tickets.where((t) => t.status == 'In Progress').toList(), 'In Progress'),
                _buildTicketList(tickets.where((t) => t.status == 'Resolved').toList(), 'Resolved'),
              ],
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateTicketPage()));
          },
          backgroundColor: AppColors.primary,
          icon: const Icon(Icons.add, color: Colors.white),
          label: const Text('Buat Tiket', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildTicketList(List<Ticket> tickets, String filter) {
    if (tickets.isEmpty) {
      return const Center(child: Text('Tidak ada tiket.'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        final ticket = tickets[index];
        final color = _getStatusColor(ticket.status);
        
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            title: Text(ticket.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text('ID: ${ticket.id} • Prio: ${ticket.priority}'),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 14, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5)),
                    const SizedBox(width: 4),
                    Text(
                      '${ticket.createdAt.day}/${ticket.createdAt.month}/${ticket.createdAt.year}',
                      style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5)),
                    ),
                  ],
                ),
              ],
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: color.withOpacity(0.5)),
              ),
              child: Text(ticket.status, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => TicketDetailPage(ticket: ticket)));
            },
          ),
        );
      },
    );
  }
}