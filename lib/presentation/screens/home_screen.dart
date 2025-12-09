import 'package:flutter/material.dart';
import 'package:kuman_yukk/core/app_colors.dart';
import 'package:kuman_yukk/data/models/category_model.dart';
import 'package:kuman_yukk/data/models/product_model.dart'; // Import model
import 'package:kuman_yukk/data/services/api_service.dart';
import 'package:kuman_yukk/presentation/widgets/category_card.dart';
import 'package:kuman_yukk/presentation/widgets/recommended_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          children: [
            _buildAppBar(context),
            const SizedBox(height: 20),
            _buildSearchBar(context), // Search sekarang aktif
            const SizedBox(height: 20),
            _buildPromoBanner(),
            const SizedBox(height: 20),

            // KATEGORI DARI API
            _buildSectionTitle('Kategori', () {}),
            const SizedBox(height: 16),
            _buildCategoryList(context),
            const SizedBox(height: 20),

            // REKOMENDASI (Kita ambil semua makanan dari search kosong sebagai contoh)
            _buildSectionTitle('Recommended', () {}),
            const SizedBox(height: 16),
            _buildRecommendedList(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, VoidCallback onViewAll) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          if (title == 'Recommended')
            TextButton(
              onPressed: onViewAll,
              child: const Text(
                'Lihat semua >',
                style: TextStyle(color: AppColors.primary, fontSize: 16),
              ),
            ),
        ],
      ),
    );
  }

  // --- WIDGET KATEGORI DENGAN API ---
  Widget _buildCategoryList(BuildContext context) {
    return FutureBuilder<List<CategoryModel>>(
      future: ApiService().getCategories(), // Panggil API
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("Data Kosong"));
        }

        return SizedBox(
          height: 120, // Tinggi area scroll
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final category = snapshot.data![index];
              return GestureDetector(
                onTap: () {
                  // Kirim Map argumen (ID dan Nama)
                  Navigator.pushNamed(
                    context,
                    '/category',
                    arguments: {'id': category.id, 'name': category.name},
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: CategoryCard(category: category),
                ),
              );
            },
          ),
        );
      },
    );
  }

  // --- WIDGET RECOMMENDED DENGAN API (Opsional: Ambil random/search) ---
  Widget _buildRecommendedList() {
    return FutureBuilder<List<ProductModel>>(
      future: ApiService().searchMeals(''), // Ambil semua data sebagai contoh
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const SizedBox();
        }

        return SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              return RecommendedCard(product: snapshot.data![index]);
            },
          ),
        );
      },
    );
  }

  // --- Widget Lainnya (AppBar, SearchBar, Promo) ---

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GestureDetector(
        onTap: () {
          // Navigasi ke halaman Search saat diklik
          Navigator.pushNamed(context, '/search');
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: AppColors.textGrey, size: 28),
              const SizedBox(width: 12),
              Text(
                'Cari Makanan (API)...',
                style: const TextStyle(color: AppColors.textGrey, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          // Gambar profil masih lokal (asset) tidak apa-apa
          const CircleAvatar(
            radius: 24,
            backgroundImage: AssetImage('assets/images/profile.png'),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selamat Datang 👋',
                style: TextStyle(color: AppColors.textGrey, fontSize: 16),
              ),
              const Text(
                'Marcus Aurelius',
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/order'),
            icon: const Icon(Icons.shopping_bag_outlined, size: 30),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoBanner() {
    // Banner promo masih statis (Asset) tidak apa-apa untuk UAS
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: Image.asset(
          'assets/images/promo_banner.png',
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (ctx, err, _) =>
              Container(height: 200, color: Colors.grey),
        ),
      ),
    );
  }
}
