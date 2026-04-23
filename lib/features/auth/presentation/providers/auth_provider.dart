import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {
    // Initial state is nothing (void)
  }

  // Simulasi Login
  Future<bool> login(String email, String password) async {
    state = const AsyncLoading();
    // Simulasi proses network 1.5 detik
    await Future.delayed(const Duration(milliseconds: 1500));
    
    // Logika sederhana: anggap selalu sukses kecuali email kosong
    if (email.isNotEmpty && password.isNotEmpty) {
      state = const AsyncData(null);
      return true; // Sukses
    } else {
      state = AsyncError('Email dan Password harus diisi', StackTrace.current);
      return false; // Gagal
    }
  }

  // Simulasi Register
  Future<bool> register(String name, String email, String password) async {
    state = const AsyncLoading();
    await Future.delayed(const Duration(milliseconds: 1500));
    state = const AsyncData(null);
    return true; 
  }

  // Simulasi Reset Password
  Future<bool> resetPassword(String email) async {
    state = const AsyncLoading();
    await Future.delayed(const Duration(milliseconds: 1500));
    state = const AsyncData(null);
    return true;
  }
}

final authProvider = AsyncNotifierProvider<AuthNotifier, void>(() {
  return AuthNotifier();
});