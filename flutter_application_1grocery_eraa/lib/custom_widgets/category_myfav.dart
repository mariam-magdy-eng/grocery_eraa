import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/models/myfav_model.dart';

class CategoryMyfav extends StatelessWidget {
  final MyfavModel myfav;
  const CategoryMyfav({super.key, required this.myfav});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(myfav.image, width: 68, height: 68, fit: BoxFit.contain),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                myfav.title,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Color(0xff181725),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                myfav.subtitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xff7C7C7C),
                ),
              ),
              const SizedBox(height: 10),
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
    );
  }
}
