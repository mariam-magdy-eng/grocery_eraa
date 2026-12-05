import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/category_myfav.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/sign_log_custom.dart';
import 'package:flutter_application_1grocery_eraa/models/myfav_model.dart';

class MyfavScreen extends StatelessWidget {
  const MyfavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My favorite",
          style: TextStyle(
            color: Color(0xff181725),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 2, thickness: 2, color: Color(0xffE2E2E2)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: ListView.separated(
          itemCount: myfavList.length,
          separatorBuilder: (context, index) =>
              const Divider(height: 28, thickness: 1, color: Color(0xffE2E2E2)),
          itemBuilder: (context, index) {
            return CategoryMyfav(myfav: myfavList[index]);
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: CustomButton(text: "Add All To Cart", onTap: () {}),
        ),
      ),
    );
  }
}
