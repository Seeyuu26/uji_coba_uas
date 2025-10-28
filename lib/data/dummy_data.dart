import 'models/category_model.dart';
import 'models/product_model.dart';

// Data untuk Kategori di Home Screen [cite: 139]
final List<CategoryModel> dummyCategories = [
  CategoryModel(
    name: 'Menu utama',
    image: 'assets/images/menu.png',
    menuCount: 14,
  ),
  CategoryModel(
    name: 'Appetizer',
    image: 'assets/images/appetizer.png',
    menuCount: 6,
  ),
  CategoryModel(name: 'Drinks', image: 'assets/images/drink.png', menuCount: 4),
  CategoryModel(
    name: 'Dessert',
    image: 'assets/images/dessert.png',
    menuCount: 8,
  ),
];

// Data untuk Rekomendasi di Home Screen [cite: 142]
final List<ProductModel> dummyRecommended = [
  ProductModel(
    name: 'Mie Bancir',
    image: 'assets/images/mie_bancir.png',
    price: 'Rp22.000 - Rp24.000',
    isPromo: true,
    isFavorite: true,
  ),
  ProductModel(
    name: 'Regal Dessert',
    image: 'assets/images/regal_dessert.png',
    price: 'Rp10.500',
    isFavorite: false,
  ),
];

// Data untuk Halaman Sub Kategori "Menu Utama"
final List<ProductModel> dummyMainMenu = [
  ProductModel(
    name: 'Soto Banjar',
    image: 'assets/images/soto_banjar.png',
    price: 'Rp47.000',
    isPromo: true,
    isFavorite: true,
  ),
  ProductModel(
    name: 'Bubur Baayak',
    image: 'assets/images/bubur_baayak.png',
    price: 'Rp10.000',
  ),
  ProductModel(
    name: 'Sop Banjar',
    image: 'assets/images/sop_banjar.png',
    price: 'Rp22.000 - 27.000',
  ),
  ProductModel(
    name: 'Sop Mutiara',
    image: 'assets/images/sop_mutiara.png',
    price: 'Rp25.000',
  ),
  ProductModel(
    name: 'Nasi Kuning Banjarmasin',
    image: 'assets/images/nasi_kuning.png',
    price: 'Rp13.000 - 20.000',
  ),
  ProductModel(
    name: 'Lamang',
    image: 'assets/images/lamang.png',
    price: 'Rp50.000',
  ),
];
