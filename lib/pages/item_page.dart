import 'package:flutter/material.dart';
import '../models/item.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Ambil data Item dari arguments
    final itemArgs = ModalRoute.of(context)!.settings.arguments as Item;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail Barang')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 2. Tampilkan nama & harga
            Text(
              itemArgs.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ), // Text
            const SizedBox(height: 12),
            Text(
              'Harga: Rp ${itemArgs.price}',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.teal,
                fontWeight: FontWeight.w600,
              ), // TextStyle
            ), // Text
            const SizedBox(height: 24),
            Text(
              'Deskripsi:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ), // Text
            const SizedBox(height: 8),
            const Text(
              'Anda bisa mengubah teks ini menjadi deskripsi barang yang lebih lengkap '
              'sesuai instruksi praktikum.',
            ), // Text
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // 3. Kembali ke halaman sebelumnya
                  Navigator.pop(context);
                },
                child: const Text('Kembali'),
              ), // ElevatedButton
            ), // Center
          ], // Column
        ), // Padding
      ), // Scaffold
    );
  }
} // Class ItemPage
