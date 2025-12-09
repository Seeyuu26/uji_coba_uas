import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:kuman_yukk/data/models/category_model.dart';
import 'package:kuman_yukk/data/models/product_model.dart';

class ApiService {
  // PENTING: GANTI IP INI SESUAI DEVICE
  // Emulator Android Studio: 'http://10.0.2.2:8000/api'
  // HP Fisik: 'http://192.168.x.x:8000/api' (Cek IP Laptop Anda)
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  // 1. Ambil Kategori
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/categories'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List<dynamic> data = jsonResponse['data'];
        return data.map((json) => CategoryModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat kategori');
      }
    } catch (e) {
      throw Exception('Error koneksi: $e');
    }
  }

  // 2. Ambil Makanan per Kategori
  Future<List<ProductModel>> getMealsByCategory(int categoryId) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/meals/$categoryId'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List<dynamic> data = jsonResponse['data'];
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal memuat makanan');
      }
    } catch (e) {
      throw Exception('Error koneksi: $e');
    }
  }

  // 3. Cari Makanan
  Future<List<ProductModel>> searchMeals(String query) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/search?s=$query'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List<dynamic> data = jsonResponse['data'];
        return data.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal mencari makanan');
      }
    } catch (e) {
      throw Exception('Error koneksi: $e');
    }
  }
}
