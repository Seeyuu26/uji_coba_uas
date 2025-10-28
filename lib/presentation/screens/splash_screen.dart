import 'package:flutter/material.dart';
// Pastikan path import ini sesuai dengan struktur folder Anda
import 'package:kuman_yukk/core/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void goToHome() {
      Navigator.pushReplacementNamed(context, '/main');
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // --- MENGGANTI SPACER DENGAN SIZEDBOX ---
              // const Spacer(flex: 1), // Dihapus karena terlalu rendah
              const SizedBox(height: 24), // Tambahkan jarak dari atas
              // Ubah nilai 48 ini untuk mengatur posisi
              // ----------------------------------------

              // 1. Logo
              Align(
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/images/logo.png', // Ganti 'logo.png' dengan nama file ikon Anda
                      height: 32,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'KumanYuk',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textBlack,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 1), // Spacer antara logo dan gambar
              // 2. Gambar
              // Gambar pertama
              Container(
                height: 260,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/splash_1.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 42),

              // Menambahkan gambar kedua
              Container(
                height: 260,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/splash_2.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const Spacer(flex: 1),

              // 3. Teks Tagline
              const Text(
                'Jelajahi Kelezatan Masakan Tanah Kalimantan Yang Autentik',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textBlack,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Rahasia Kekayaan Rasa Nusantara',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textGrey,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(flex: 1),

              // 4. Tombol "Get Started"
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: goToHome,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
