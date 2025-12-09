import 'package:flutter/material.dart';
import 'package:kuman_yukk/data/models/category_model.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          // GANTI DARI ASSET KE NETWORK
          backgroundImage: NetworkImage(category.imageUrl),
          backgroundColor: Colors.grey[200], // Placeholder warna
        ),
        const SizedBox(height: 8),
        Text(
          category.name,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
