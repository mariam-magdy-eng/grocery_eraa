import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/category_mycart.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/sign_log_custom.dart';
import 'package:flutter_application_1grocery_eraa/models/mycart_model.dart';
import 'package:flutter_application_1grocery_eraa/screens/checkout_screen.dart';

class MyCartScreen extends StatelessWidget {
  const MyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.all(30),
          child: const Text(
            "My Cart",
            style: TextStyle(
              color: Color(0xff181725),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(25),
          child: Divider(height: 1, thickness: 1, color: Color(0xffE2E2E2)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: ListView.separated(
          itemCount: mycartList.length,
          separatorBuilder: (context, index) =>
              const Divider(height: 28, thickness: 1, color: Color(0xffE2E2E2)),
          itemBuilder: (context, index) {
            return CategoryMycart(mycart: mycartList[index]);
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: CustomButton(
            text: "Go to Checkout",
            onTap: () {
              showModalBottomSheet(
                isScrollControlled: true,
                context: context,
                builder: (context) => const CheckoutScreen(),
              );
            },
          ),
        ),
      ),
    );
  }
}
