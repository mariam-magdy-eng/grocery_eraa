import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/custom_item.dart';

class BeveragesScreen extends StatelessWidget {
  const BeveragesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final drinks = [
      (
        image: "assets/co.png",
        title: "Diet Coke",
        subtitle: "355ml, Price",
        price: "\$1.99",
      ),
      (
        image: "assets/sp.png",
        title: "Sprite Can",
        subtitle: "325ml, Price",
        price: "\$1.50",
      ),
      (
        image: "assets/app.png",
        title: "Apple & Grape Juice",
        subtitle: "2L, Price",
        price: "\$15.99",
      ),
      (
        image: "assets/ora.png",
        title: "Orenge Juice",
        subtitle: "2L, Price",
        price: "\$15.99",
      ),
      (
        image: "assets/co2.png",
        title: "Coca Cola Can",
        subtitle: "325ml, Price",
        price: "\$4.99",
      ),
      (
        image: "assets/pep.png",
        title: "Pepsi Can",
        subtitle: "330ml, Price",
        price: "\$4.99",
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xFF181725),
            size: 20,
          ),
        ),
        title: const Text(
          "Beverages",
          style: TextStyle(
            color: Color(0xFF181725),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // TODO: افتح شاشة أو BottomSheet الفلاتر هنا
            },
            icon: const Icon(Icons.tune, color: Color(0xFF181725), size: 22),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: drinks.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.70,
            ),
            itemBuilder: (context, index) {
              final item = drinks[index];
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
      ),
    );
  }
}
