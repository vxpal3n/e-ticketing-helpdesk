import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- MODEL ---
class Ticket {
  final String id;
  final String title;
  final String description;
  final String status; // Open, In Progress, Resolved
  final String priority; // Low, Medium, High
  final DateTime createdAt;

  Ticket({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.createdAt,
  });

  Ticket copyWith({String? status}) {
    return Ticket(
      id: id,
      title: title,
      description: description,
      status: status ?? this.status,
      priority: priority,
      createdAt: createdAt,
    );
  }
}

// --- PROVIDER ---
class TicketNotifier extends AsyncNotifier<List<Ticket>> {
  @override
  Future<List<Ticket>> build() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulasi loading API
    return [
      Ticket(id: 'TKT-001', title: 'Internet Mati di Ruang Rapat', description: 'Koneksi wifi terputus sejak pagi.', status: 'Open', priority: 'High', createdAt: DateTime.now().subtract(const Duration(hours: 2))),
      Ticket(id: 'TKT-002', title: 'Request Install Software', description: 'Mohon install Adobe Illustrator di PC saya.', status: 'In Progress', priority: 'Medium', createdAt: DateTime.now().subtract(const Duration(days: 1))),
      Ticket(id: 'TKT-003', title: 'Printer Error', description: 'Printer di lantai 2 paper jam.', status: 'Resolved', priority: 'Low', createdAt: DateTime.now().subtract(const Duration(days: 2))),
    ];
  }

  // Fungsi Buat Tiket Baru
  Future<bool> createTicket(String title, String desc, String priority) async {
    state = const AsyncLoading();
    await Future.delayed(const Duration(seconds: 1));
    
    final newTicket = Ticket(
      id: 'TKT-00${(state.value?.length ?? 0) + 4}',
      title: title,
      description: desc,
      status: 'Open',
      priority: priority,
      createdAt: DateTime.now(),
    );

    final currentList = state.value ?? [];
    state = AsyncData([newTicket, ...currentList]); // Masukkan ke paling atas
    return true;
  }

  // Fungsi Admin: Update Status Tiket
  Future<void> updateTicketStatus(String id, String newStatus) async {
    final currentList = state.value ?? [];
    final updatedList = currentList.map((t) {
      if (t.id == id) {
        return t.copyWith(status: newStatus);
      }
      return t;
    }).toList();
    
    state = AsyncData(updatedList);
  }
}

final ticketProvider = AsyncNotifierProvider<TicketNotifier, List<Ticket>>(() {
  return TicketNotifier();
});