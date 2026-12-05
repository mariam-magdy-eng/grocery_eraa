import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/sign_log_custom.dart';
import 'package:flutter_application_1grocery_eraa/screens/order_accepted_screen.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xffF2F3F2),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Checkout",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
              Spacer(),
              IconButton(
                icon: const Icon(Icons.close, color: Color(0xff181725)),
                onPressed: () => Navigator.pop(context),
              ),

              SizedBox(height: 65),
            ],
          ),
          const Divider(color: Color(0xffE2E2E2B2)),
          SizedBox(height: 47, child: _buildRow("Delivery", "Select Method")),
          const Divider(color: Color(0xffE2E2E2B2)),
          SizedBox(
            height: 47,
            child: Row(
              children: const [
                Text(
                  "Pament",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff7C7C7C),
                  ),
                ),
                Spacer(),
                Icon(Icons.credit_card, color: Colors.blue),
                SizedBox(width: 8),
                Icon(Icons.chevron_right, color: Color(0xff181725)),
              ],
            ),
          ),
          const Divider(color: Color(0xffE2E2E2B2)),
          SizedBox(height: 47, child: _buildRow("Promo Code", "Pick discount")),
          const Divider(color: Color(0xffE2E2E2B2)),
          SizedBox(height: 47, child: _buildRow("Total Cost", "\$13.97")),
          const Divider(color: Color(0xffE2E2E2B2)),
          const SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "By placing an order you agree to our",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff7C7C7C),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Text(
                    " Terms",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff181725),
                    ),
                  ),
                  const Text(
                    " And",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,

                      color: Color(0xff7C7C7C),
                    ),
                  ),

                  const Text(
                    "  Conditions",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff181725),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: CustomButton(
              text: "Place Order,",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const OrderAcceptedScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String title, String trailingText) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xff7C7C7C),
            ),
          ),
          const Spacer(),
          Text(
            trailingText,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xff181725),
            ),
          ),
          const SizedBox(width: 6),
          SizedBox(
            child: const Icon(Icons.chevron_right, color: Color(0xff181725)),
          ),
        ],
      ),
    );
  }
}
