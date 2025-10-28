import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kuman_yukk/core/app_colors.dart';
import 'package:kuman_yukk/presentation/screens/category_screen.dart';
import 'package:kuman_yukk/presentation/screens/main_wrapper.dart';
import 'package:kuman_yukk/presentation/screens/splash_screen.dart';
import 'package:kuman_yukk/presentation/screens/order_screen.dart'; // <--- IMPORT SUDAH BENAR

void main() {
  runApp(const KumanYukApp());
}

class KumanYukApp extends StatelessWidget {
  const KumanYukApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KumanYuk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ).apply(bodyColor: AppColors.textBody),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.textBlack),
          titleTextStyle: TextStyle(
            color: AppColors.textBlack,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        useMaterial3: true,
      ),
      // Definisi Halaman (Routes)
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/main': (context) => const MainWrapper(),
        '/category': (context) => const CategoryScreen(),

        // --- TAMBAHKAN BARIS INI ---
        '/order': (context) => const OrderScreen(),
        // ---------------------------

        // Anda bisa tambahkan halaman detail di sini
        // '/detail': (context) => DetailScreen(),
      },
    );
  }
}
