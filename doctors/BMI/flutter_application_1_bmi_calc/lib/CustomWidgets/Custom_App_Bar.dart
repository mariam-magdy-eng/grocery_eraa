import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text(
        'BMI Calculator',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Color(0xffFFFFFF),
        ),
      ),
      centerTitle: true,
      elevation: 4,
      shadowColor: Colors.black.withValues(alpha: 0.25),
      backgroundColor: const Color(0xff24263B),
    );
  }
}
