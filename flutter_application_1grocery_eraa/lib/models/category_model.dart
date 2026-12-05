import 'package:flutter/material.dart';

class CategoryModel {
  final String title;
  final String image;
  final Color bgcolor;

  CategoryModel({
    required this.title,
    required this.image,
    required this.bgcolor,
  });
}

List<CategoryModel> categoriesList = [
  CategoryModel(
    title: "Fresh Fruits\n& Vegetable",
    image: "assets/vege.png",
    bgcolor: Color(0xFF53B175),
  ),
  CategoryModel(
    title: "Cooking Oil\n& Ghee",
    image: "assets/oil.png",
    bgcolor: Color(0xFFF8A44C),
  ),
  CategoryModel(
    title: "Meat & Fish",
    image: "assets/oil.png",
    bgcolor: Color(0xFFF7A593),
  ),

  CategoryModel(
    title: "Bakery & Snacks",
    image: "assets/bakery.png",
    bgcolor: Color(0xFFD3B0E0),
  ),
  CategoryModel(
    title: "Dairy & Eggs",
    image: "assets/eggs.png",
    bgcolor: Color(0xFFFDE598),
  ),
  CategoryModel(
    title: "Beverages",
    image: "assets/drink.png",
    bgcolor: Color(0xFFFB7DFF5),
  ),
];
