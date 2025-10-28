import 'package:flutter/material.dart';
import 'package:kuman_yukk/data/models/category_model.dart'; // Sesuaikan path import

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    // Padding tidak diperlukan di sini karena sudah diatur oleh Row di home_screen
    return Column(
      children: [
        // Lingkaran gambar dengan teks
        CircleAvatar(
          // --- UBAH ANGKA INI ---
          radius: 40, // <-- Diperbesar dari 35 menjadi 40
          // ----------------------
          backgroundImage: AssetImage(category.image),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withOpacity(0.4),
            ),
            alignment: Alignment.center,
            child: Text(
              '${category.menuCount} Menu',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12, // Font juga saya perbesar sedikit
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          category.name,
          style: const TextStyle(
            fontSize: 16, // Font juga saya perbesar sedikit
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
