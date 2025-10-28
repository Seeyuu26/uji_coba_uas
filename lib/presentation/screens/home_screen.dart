import 'package:flutter/material.dart';
// Pastikan semua path import ini benar
import 'package:kuman_yukk/core/app_colors.dart';
import 'package:kuman_yukk/data/dummy_data.dart';
import 'package:kuman_yukk/presentation/widgets/category_card.dart';
import 'package:kuman_yukk/presentation/widgets/recommended_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // <--- 'context' ada di sini
    return Scaffold(
      // DIUBAH: Mengganti background agar sesuai desain Figma (putih-pucat)
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          children: [
            // 1. Custom App Bar
            // --- PERUBAHAN 1 DI SINI ---
            _buildAppBar(context), // <-- 'context' dilewatkan
            // --------------------------
            // DIUBAH: Mengurangi spasi vertikal
            const SizedBox(height: 20),

            // 2. Search Bar
            _buildSearchBar(),
            // DIUBAH: Mengurangi spasi vertikal
            const SizedBox(height: 20),

            // 3. Promo Banner
            _buildPromoBanner(),
            // DIUBAH: Mengurangi spasi vertikal
            const SizedBox(height: 20),

            // 4. Kategori
            _buildSectionTitle('Kategori', () {}),
            const SizedBox(height: 16),

            // --- PERBAIKAN DI SINI ---
            _buildCategoryList(context), // <--- 'context' dilewatkan ke method
            // DIUBAH: Mengurangi spasi vertikal
            const SizedBox(height: 20),

            // 5. Recommended
            _buildSectionTitle('Recommended', () {}),
            const SizedBox(height: 16),
            _buildRecommendedList(),
          ],
        ),
      ),
    );
  }

  // Widget untuk Judul Section (Kategori, Recommended)
  Widget _buildSectionTitle(String title, VoidCallback onViewAll) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            // DIUBAH: Ukuran font diperbesar
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          if (title == 'Recommended')
            TextButton(
              onPressed: onViewAll,
              child: const Text(
                'Lihat semua >',
                // DIUBAH: Ukuran font diperbesar
                style: TextStyle(color: AppColors.primary, fontSize: 20),
              ),
            ),
        ],
      ),
    );
  }

  // --- PERBAIKAN DI SINI ---
  // Widget untuk list Kategori
  Widget _buildCategoryList(BuildContext context) {
    // <--- 'context' diterima di sini
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: dummyCategories.map((category) {
          return GestureDetector(
            onTap: () {
              // Sekarang 'context' sudah dikenali
              Navigator.pushNamed(context, '/category');
            },
            child: CategoryCard(category: category),
          );
        }).toList(),
      ),
    );
  }
  // ----------------------------------------

  // Widget untuk list Recommended
  Widget _buildRecommendedList() {
    // DIUBAH: Tinggi card disesuaikan
    return SizedBox(
      height: 250,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        itemCount: dummyRecommended.length,
        itemBuilder: (context, index) {
          final product = dummyRecommended[index];
          return RecommendedCard(product: product);
        },
      ),
    );
  }

  // Widget untuk Promo Banner
  Widget _buildPromoBanner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Image.asset(
              'assets/images/promo_banner.png',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.black.withOpacity(0.6)),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Soto Banjar  |   Kerupuk   |  Minum',
                    // DIUBAH: Ukuran font diperbesar
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Dapatkan paket murah hanya\ndi KumanYuk sekarang!',
                    style: TextStyle(
                      color: Colors.white,
                      // DIUBAH: Ukuran font diperbesar
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Hanya 20rb',
                        style: TextStyle(
                          color: Colors.white,
                          // DIUBAH: Ukuran font diperbesar
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 22),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          'Pesan Sekarang',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk Search Bar
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: TextField(
        // DIUBAH: Menambahkan style font
        style: const TextStyle(fontSize: 14),
        decoration: InputDecoration(
          hintText: 'Cari Makanan Disini...',
          // DIUBAH: Menambahkan style font
          hintStyle: const TextStyle(color: AppColors.textGrey, fontSize: 14),
          prefixIcon: const Icon(
            Icons.search,
            color: AppColors.textGrey,
            size: 28,
          ),
          filled: true,
          // DIUBAH: Mengganti warna background search agar sesuai desain
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            // DIUBAH: Menambahkan border abu-abu tipis
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: AppColors.primary, width: 2),
          ),
          // DIUBAH: Menyesuaikan padding internal
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  // --- PERUBAHAN 2 DI SINI ---
  // Widget untuk App Bar custom
  Widget _buildAppBar(BuildContext context) {
    // <-- 'context' diterima
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            // --- DIUBAH ---
            // Pastikan Anda menaruh file (misal: 'profile.png') di folder assets/images/
            backgroundImage: AssetImage('assets/images/profile.png'),
            // ----------------
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selamat Datang 👋',
                // DIUBAH: Ukuran font diperbesar
                style: TextStyle(color: AppColors.textGrey, fontSize: 16),
              ),
              Text(
                'Marcus Aurelius',
                // DIUBAH: Ukuran font diperbesar
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () {
              // Navigasi ke halaman pesanan
              Navigator.pushNamed(
                context,
                '/order',
              ); // <-- Navigasi ditambahkan
            },
            // DIUBAH: Ukuran icon diperbesar
            icon: const Icon(Icons.shopping_bag_outlined, size: 30),
          ),
          IconButton(
            onPressed: () {},
            // DIUBAH: Ukuran icon diperbesar
            icon: const Icon(Icons.notifications_none_outlined, size: 30),
          ),
        ],
      ),
    );
  }
}
