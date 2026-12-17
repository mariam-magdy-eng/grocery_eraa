import 'package:flutter/material.dart';

class CustomeGender extends StatelessWidget {
  final String image;
  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

  const CustomeGender({
    super.key,
    required this.image,
    required this.title,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        height: 180,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xffE83D67) : const Color(0xff24263B),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              width: 96,
              height: 96,
              color: const Color(0xffFFFFFF),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                color: Color(0xff8B8C9E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
