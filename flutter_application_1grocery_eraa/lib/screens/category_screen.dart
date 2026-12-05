import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/category_card.dart';
import 'package:flutter_application_1grocery_eraa/models/category_model.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Find Products"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: categoriesList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 174.5 / 189.11,
          ),
          itemBuilder: (context, index) {
            return CategoryCard(category: categoriesList[index]);
          },
        ),
      ),
    );
  }
}
