class ProductModel {
  final int id;
  final String name;
  final String imageUrl;
  final int price;

  ProductModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      imageUrl: json['image_url'],
      price: json['price'],
    );
  }
}
