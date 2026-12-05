import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/models/category_model.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 174.5,
      height: 189.11,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: category.bgcolor.withOpacity(0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: category.bgcolor.withOpacity(0.70),
          width: 1.2,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: category.image.isNotEmpty
                ? Image.asset(category.image, fit: BoxFit.contain)
                : const Icon(Icons.shopping_basket, size: 64),
          ),
          const SizedBox(height: 12),
          Text(
            category.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}
