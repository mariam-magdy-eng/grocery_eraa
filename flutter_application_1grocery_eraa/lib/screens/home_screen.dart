import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/custom_item.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/custom_row.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _buildSection({
    required String title,
    required List<({String image, String title, String subtitle, String price})>
    items,
    VoidCallback? onSeeAllTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF181725),
                ),
              ),
              GestureDetector(
                onTap: onSeeAllTap ?? () {},
                child: const Text(
                  "See all",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF53B175),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              final data = items[index];
              return CustomItem(
                item: CustomItemModel(
                  imagePath: data.image,
                  title: data.title,
                  subtitle: data.subtitle,
                  price: data.price,
                  onAddTap: () {},
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const exclusiveOffers = [
      (
        image: "assets/banana.png",
        title: "Organic Bananas",
        subtitle: "7pcs, Priceg",
        price: "\$4.99",
      ),
      (
        image: "assets/apple.png",
        title: "Red Apple",
        subtitle: "1kg, Priceg",
        price: "\$4.99",
      ),
    ];

    const bestSelling = [
      (
        image: "assets/redpepper.png",
        title: "Pell Red Pepper",
        subtitle: "1kg, Priceg",
        price: "\$4.99",
      ),
      (
        image: "assets/ginger.png",
        title: "Ginger",
        subtitle: "250 gm, Priceg",
        price: "\$4.99",
      ),
    ];

    const groceries = [
      (
        image: "assets/beefbone.png",
        title: "Beef Bone",
        subtitle: "1kg, Priceg",
        price: "\$4.99",
      ),
      (
        image: "assets/koky.png",
        title: "Broiler Chicken",
        subtitle: "1kg, Priceg",
        price: "\$4.99",
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Center(
                child: Image.asset(
                  "assets/carrot.png",
                  width: 38,
                  height: 43,
                  color: const Color(0xFFF3603F),
                ),
              ),
              const SizedBox(height: 8),
              const SizedBox(
                height: 44,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      color: Color(0xFF4C4F4D),
                      size: 24,
                    ),
                    SizedBox(width: 6),
                    Text(
                      "Dhaka, Banassre",
                      style: TextStyle(
                        color: Color(0xFF4C4F4D),
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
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
                      hintText: "Search Store",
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
              const SizedBox(height: 16),
              const HomeSlider(),
              const SizedBox(height: 22),
              _buildSection(title: "Exclusive Offer", items: exclusiveOffers),
              const SizedBox(height: 22),
              _buildSection(title: "Best Selling", items: bestSelling),
              const SizedBox(height: 22),
              _buildSection(title: "Groceries", items: groceries),
            ],
          ),
        ),
      ),
    );
  }
}

const List<String> sliderImages = [
  "https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=1000&q=80",
  "https://images.unsplash.com/photo-1610832958506-aa56368176cf?auto=format&fit=crop&w=1000&q=80",
];

class HomeSlider extends StatefulWidget {
  const HomeSlider({super.key});

  @override
  State<HomeSlider> createState() => _HomeSliderState();
}

class _HomeSliderState extends State<HomeSlider> {
  int activeindex = 0;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        CarouselSlider(
          options: CarouselOptions(
            reverse: true,
            height: 115.0,
            autoPlayCurve: Curves.fastOutSlowIn,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 3),
            viewportFraction: 0.92,
            enlargeCenterPage: true,
            enlargeFactor: 0.15,
            onPageChanged: (index, reason) {
              setState(() {
                activeindex = index;
              });
            },
          ),
          items: sliderImages.map((imageUrl) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: MediaQuery.of(context).size.width,
                color: const Color(0xFFF2F3F2),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: Colors.grey,
                      ),
                    );
                  },
                ),
              ),
            );
          }).toList(),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AnimatedSmoothIndicator(
            activeIndex: activeindex,
            count: sliderImages.length,
            effect: ExpandingDotsEffect(activeDotColor: Color(0xff53B175)),
          ),
        ),
      ],
    );
  }
}
