import 'package:flutter/material.dart';
// Sesuaikan path import ini
import 'package:kuman_yukk/core/app_colors.dart';
import 'package:kuman_yukk/data/dummy_data.dart';
import 'package:kuman_yukk/data/models/product_model.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil 3 item pertama dari dummy data sebagai contoh
    final List<ProductModel> orderItems = [
      dummyMainMenu[0],
      dummyMainMenu[2],
      dummyMainMenu[3], // Sesuaikan ini dengan data keranjang Anda
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Pesanan Saya'),
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Daftar item pesanan
          ...orderItems.map((item) => _buildOrderItem(item)),

          const SizedBox(height: 24),

          // Bagian Catatan
          _buildNotesSection(),
        ],
      ),
      // Bottom Bar untuk Total dan Tombol Pesan
      bottomNavigationBar: _buildSummaryBottomBar(context),
    );
  }

  // Widget untuk satu item pesanan
  Widget _buildOrderItem(ProductModel product) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.asset(
                product.image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    product.price, // Harga harus disesuaikan
                    style: const TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            // Tombol Counter
            _buildQuantityCounter(),
          ],
        ),
      ),
    );
  }

  // Widget untuk counter + / -
  Widget _buildQuantityCounter() {
    return Row(
      children: [
        // Tombol Kurang
        InkWell(
          onTap: () {},
          child: Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: const Icon(
              Icons.remove,
              size: 16,
              color: AppColors.textGrey,
            ),
          ),
        ),
        // Jumlah
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0),
          child: Text(
            '1',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        // Tombol Tambah
        InkWell(
          onTap: () {},
          child: Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: const Icon(Icons.add, size: 16, color: AppColors.textBlack),
          ),
        ),
      ],
    );
  }

  // Widget untuk bagian catatan
  Widget _buildNotesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Catatan (Opsional)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        TextField(
          maxLength: 200, // Menampilkan counter 0/200
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Contoh: Banyakin porsinya ya!',
            hintStyle: const TextStyle(color: AppColors.textGrey),
            prefixIcon: const Icon(
              Icons.edit_note_outlined,
              color: AppColors.textGrey,
            ),
            filled: true,
            fillColor: Colors.grey.shade100,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  // Widget untuk bottom bar
  Widget _buildSummaryBottomBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        16.0,
        16.0,
        16.0,
        MediaQuery.of(context).padding.bottom + 16.0, // Padding aman area bawah
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Baris Total Harga
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                'Rp89.000', // Ini harus dihitung dinamis
                style: TextStyle(
                  color: AppColors.textBlack,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Tombol Tambah Pesanan
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Tambah Pesanan',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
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
