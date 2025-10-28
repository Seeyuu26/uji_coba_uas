import 'package:flutter/material.dart';
// Sesuaikan path import
import 'package:kuman_yukk/core/app_colors.dart';
import 'package:kuman_yukk/data/models/product_model.dart';

class MenuItemCard extends StatelessWidget {
  final ProductModel product;
  const MenuItemCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Gambar dengan Promo dan Like
          Stack(
            children: [
              Image.asset(
                product.image,
                height: 165, // Tinggi gambar
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              // Tag Promo
              if (product.isPromo)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Promo',
                      style: TextStyle(
                        color: AppColors.textBlack,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              // Icon Like
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  height: 28,
                  width: 28,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    product.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: product.isFavorite ? Colors.red : AppColors.textGrey,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),
          // Detail Teks
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  // --- UBAH UKURAN FONT NAMA DI SINI ---
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16, // <-- Diperbesar (misal: 16)
                  ),
                  // ------------------------------------
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  product.price,
                  // --- UBAH UKURAN FONT HARGA DI SINI ---
                  style: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 14, // <-- Diperbesar (misal: 14)
                  ),
                  // --------------------------------------
                ),
              ],
            ),
          ),
          const Spacer(),
          // Tombol Tambah
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                'Tambah',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
