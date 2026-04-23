import 'package:flutter_riverpod/flutter_riverpod.dart';

// Model sederhana untuk statistik
class TicketStats {
  final int total;
  final int open;
  final int inProgress;
  final int resolved;

  TicketStats({
    required this.total,
    required this.open,
    required this.inProgress,
    required this.resolved,
  });
}

class DashboardNotifier extends AsyncNotifier<TicketStats> {
  @override
  Future<TicketStats> build() async {
    // Simulasi fetch data dari API
    await Future.delayed(const Duration(seconds: 1));
    return TicketStats(
      total: 24,
      open: 5,
      inProgress: 3,
      resolved: 16,
    );
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    await Future.delayed(const Duration(seconds: 1));
    state = AsyncData(TicketStats(
      total: 25,
      open: 6,
      inProgress: 3,
      resolved: 16,
    ));
  }
}

final dashboardProvider = AsyncNotifierProvider<DashboardNotifier, TicketStats>(() {
  return DashboardNotifier();
});