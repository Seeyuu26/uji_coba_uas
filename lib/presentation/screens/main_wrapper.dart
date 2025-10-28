import 'package:flutter/material.dart';
import 'package:kuman_yukk/core/app_colors.dart'; // Sesuaikan path import
import 'package:kuman_yukk/presentation/screens/account_screen.dart'; // Sesuaikan path import
import 'package:kuman_yukk/presentation/screens/favorites_screen.dart'; // Sesuaikan path import
import 'package:kuman_yukk/presentation/screens/history_screen.dart'; // Sesuaikan path import
import 'package:kuman_yukk/presentation/screens/home_screen.dart'; // Sesuaikan path import

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  // Daftar halaman untuk BottomNav
  final List<Widget> _pages = [
    const HomeScreen(),
    const HistoryScreen(),
    const FavoritesScreen(),
    const AccountScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      // --- PERUBAHAN DI SINI ---
      bottomNavigationBar: SizedBox(
        height: 90, // <-- 1. UBAH TINGGI BAR DI SINI (misal: 70)
        child: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Beranda',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined),
              activeIcon: Icon(Icons.receipt_long),
              label: 'Riwayat',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border),
              activeIcon: Icon(Icons.favorite),
              label: 'Suka',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Akun',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textGrey,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          showUnselectedLabels: true,

          // Properti untuk mengubah ukuran
          iconSize: 35, // <-- 2. UBAH UKURAN IKON DI SINI (misal: 30)
          selectedFontSize: 16, // <-- 3. UBAH UKURAN TULISAN (misal: 14)
          unselectedFontSize: 16, // <-- 3. UBAH UKURAN TULISAN (misal: 14)
        ),
      ),
      // --------------------------
    );
  }
}

// --- Placeholder untuk halaman lain ---

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Halaman Riwayat')));
  }
}

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Halaman Suka')));
  }
}

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Halaman Akun')));
  }
}
