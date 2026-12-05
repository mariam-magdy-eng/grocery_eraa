import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/models/mycart_model.dart';

class CategoryMycart extends StatelessWidget {
  final MycartModel mycart;
  const CategoryMycart({super.key, required this.mycart});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 17, horizontal: 16),
      child: Row(
        children: [
          Image.asset(mycart.image, width: 68, height: 68, fit: BoxFit.contain),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  mycart.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,

                    fontSize: 16,
                    color: Color(0xff181725),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  mycart.subtitle,
                  style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xff7C7C7C),
                  ),
                ),
                const SizedBox(height: 10),
                const counter(),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: const [
              Icon(Icons.close, color: Color(0xffB3B3B3)),
              SizedBox(height: 28),
              Text(
                "\$4.66",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color(0xff181725),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class counter extends StatelessWidget {
  const counter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xffE2E2E2), width: 1.2),
          ),
          child: const Icon(Icons.remove, size: 18, color: Color(0xffB3B3B3)),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            "1",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Color(0xff181725),
            ),
          ),
        ),
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xffE2E2E2), width: 1.2),
          ),
          child: const Icon(Icons.add, size: 18, color: Color(0xff53B175)),
        ),
      ],
    );
  }
}
