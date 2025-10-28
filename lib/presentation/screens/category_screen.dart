import 'package:flutter/material.dart';
// Sesuaikan path import
import 'package:kuman_yukk/data/dummy_data.dart';
import 'package:kuman_yukk/presentation/widgets/menu_item_card.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Menu Utama'),

        // --- TAMBAHAN DI SINI ---
        titleTextStyle: const TextStyle(
          color: Colors.black, // Pastikan warna teks sesuai
          fontSize: 24, // <-- UBAH UKURAN FONT DI SINI
          fontWeight: FontWeight.w800, // <-- TAMBAHAN BOLD
        ),

        // -------------------------
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.share_outlined)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: dummyMainMenu.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.7,
          ),
          itemBuilder: (context, index) {
            final product = dummyMainMenu[index];
            return MenuItemCard(product: product);
          },
        ),
      ),
    );
  }
}
