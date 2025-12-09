import 'package:flutter/material.dart';
import 'package:kuman_yukk/data/models/product_model.dart';
import 'package:kuman_yukk/data/services/api_service.dart';
import 'package:kuman_yukk/core/app_colors.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<ProductModel> _searchResults = [];
  bool _isLoading = false;

  void _search(String query) async {
    setState(() => _isLoading = true);
    try {
      final results = await ApiService().searchMeals(query);
      setState(() {
        _searchResults = results;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Cari Soto, Nasi, dll...',
            border: InputBorder.none,
          ),
          onSubmitted: _search,
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _searchResults.isEmpty
          ? const Center(child: Text("Ketik nama makanan lalu enter"))
          : ListView.builder(
              itemCount: _searchResults.length,
              padding: const EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final meal = _searchResults[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(8),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        meal.imageUrl,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      meal.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Rp ${meal.price}",
                      style: const TextStyle(color: AppColors.primary),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
