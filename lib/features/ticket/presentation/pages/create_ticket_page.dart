import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/ticket_provider.dart';

class CreateTicketPage extends ConsumerStatefulWidget {
  const CreateTicketPage({super.key});

  @override
  ConsumerState<CreateTicketPage> createState() => _CreateTicketPageState();
}

class _CreateTicketPageState extends ConsumerState<CreateTicketPage> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  String _selectedPriority = 'Medium';
  bool _hasAttachment = false; // Simulasi lampiran

  void _handleSubmit() async {
    if (_titleController.text.isEmpty || _descController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Judul dan Deskripsi wajib diisi')));
      return;
    }

    final success = await ref.read(ticketProvider.notifier).createTicket(
      _titleController.text,
      _descController.text,
      _selectedPriority,
    );

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Tiket berhasil dibuat!')));
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ticketState = ref.watch(ticketProvider);
    final isLoading = ticketState.isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Buat Tiket Baru')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Judul Kendala', hintText: 'Contoh: Wifi Mati'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descController,
              maxLines: 5,
              decoration: const InputDecoration(labelText: 'Deskripsi Detail', hintText: 'Jelaskan kendala secara rinci...'),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedPriority,
              decoration: const InputDecoration(labelText: 'Prioritas'),
              items: ['Low', 'Medium', 'High'].map((String value) {
                return DropdownMenuItem<String>(value: value, child: Text(value));
              }).toList(),
              onChanged: (newValue) {
                setState(() => _selectedPriority = newValue!);
              },
            ),
            const SizedBox(height: 24),
            
            // Simulasi Upload Lampiran (FR-005)
            OutlinedButton.icon(
              onPressed: () {
                setState(() => _hasAttachment = !_hasAttachment);
              },
              icon: Icon(_hasAttachment ? Icons.check_circle : Icons.upload_file),
              label: Text(_hasAttachment ? 'Lampiran.jpg Ditambahkan' : 'Upload Lampiran (Opsional)'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : _handleSubmit,
                child: isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('Kirim Tiket'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}