import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/custom_item.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final eggs = [
      (
        image: "assets/egg1.png",
        title: "Egg Chicken Red",
        subtitle: "4pcs, Priceg",
        price: "\$1.99",
      ),
      (
        image: "assets/egg2.png",
        title: "Egg Chicken White",
        subtitle: "180g, Price",
        price: "\$1.50",
      ),
      (
        image: "assets/egg3.png",
        title: "Egg Pasta ",
        subtitle: "30gm, Price",
        price: "\$15.99",
      ),
      (
        image: "assets/egg4.png",
        title: "Egg Noodles",
        subtitle: "2L, Price",
        price: "\$15.99",
      ),
      (
        image: "assets/egg5.png",
        title: "Mayonnais Eggless",
        subtitle: "4pcs, Priceg",
        price: "\$1.99",
      ),
      (
        image: "assets/egg6.png",
        title: "Egg Noodles",
        subtitle: "180g, Price",
        price: "\$1.50",
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SizedBox(
                  height: 52,
                  width: double.infinity,
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF181B19),
                        size: 22,
                      ),
                      suffixIcon: const Icon(
                        Icons.close,
                        color: Color(0xFF181B19),
                        size: 22,
                      ),
                      hintText: "Eggs",
                      hintStyle: const TextStyle(
                        color: Color(0xFF7C7C7C),
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF2F3F2),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: const BorderSide(
                          color: Color(0xFF181B19),
                          width: 1.2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: eggs.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final item = eggs[index];
                    return CustomItem(
                      item: CustomItemModel(
                        imagePath: item.image,
                        title: item.title,
                        subtitle: item.subtitle,
                        price: item.price,
                        onAddTap: () {},
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
