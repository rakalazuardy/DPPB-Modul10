import 'package:flutter/material.dart';
import '../models/item.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // 1. Data dummy barang belanja
  List<Item> get items => const [
    Item(name: 'Sabun Mandi', price: 5000),
    Item(name: 'Shampoo', price: 12000),
    Item(name: 'Pasta Gigi', price: 8000),
    Item(name: 'Minyak Goreng 1L', price: 18000),
    Item(name: 'Gula Pasir 1kg', price: 15000),
  ];

  @override
  Widget build(BuildContext context) {
    // 2. Scaffold + AppBar
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Belanja'), centerTitle: true),
      // 3. ListView.builder menampilkan semua item
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          // ... (sisa body builder)
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: InkWell(
              onTap: () {
                // 5. Navigasi + kirim data ke ItemPage
                Navigator.pushNamed(
                  context,
                  '/item',
                  arguments: item, // <= data yang dikirim
                );
              },
              child: ListTile(
                title: Text(item.name),
                subtitle: Text('Rp ${item.price}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ), // ListTile
            ), // InkWell
          ); // Card
        },
      ), // ListView.builder
    ); // Scaffold
  }
} // Class HomePage
