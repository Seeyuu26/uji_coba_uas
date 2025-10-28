class ProductModel {
  final String name;
  final String image; // Path ke gambar aset
  final String price;
  final bool isPromo;
  final bool isFavorite;

  ProductModel({
    required this.name,
    required this.image,
    required this.price,
    this.isPromo = false,
    this.isFavorite = false,
  });
}
