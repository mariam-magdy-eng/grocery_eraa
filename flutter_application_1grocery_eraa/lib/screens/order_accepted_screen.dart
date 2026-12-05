import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/sign_log_custom.dart';
import 'package:flutter_application_1grocery_eraa/screens/dialog_dcreen.dart';
import 'package:flutter_application_1grocery_eraa/screens/home_screen.dart';

class OrderAcceptedScreen extends StatelessWidget {
  const OrderAcceptedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xffF6E9F2), Color(0xffFFFFFF), Color(0xffEBF6EE)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const Spacer(flex: 2),
                SizedBox(
                  width: 240,
                  height: 220,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Positioned(
                        top: 28,
                        left: 52,
                        child: _ConfettiDot(color: Color(0xff53B175), size: 9),
                      ),
                      const Positioned(
                        top: 22,
                        right: 48,
                        child: _ConfettiDot(color: Color(0xffF3603F), size: 8),
                      ),
                      const Positioned(
                        bottom: 34,
                        left: 44,
                        child: _ConfettiDot(color: Color(0xff5383EC), size: 9),
                      ),
                      const Positioned(
                        bottom: 26,
                        right: 54,
                        child: _ConfettiDot(color: Color(0xffF8A44C), size: 9),
                      ),
                      Positioned(
                        top: 105,
                        left: 16,
                        child: Transform.rotate(
                          angle: 0.6,
                          child: Container(
                            width: 14,
                            height: 5,
                            decoration: BoxDecoration(
                              color: const Color(0xff5383EC),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 52,
                        right: 26,
                        child: Transform.rotate(
                          angle: -0.5,
                          child: Container(
                            width: 14,
                            height: 5,
                            decoration: BoxDecoration(
                              color: const Color(0xff9B7EDE),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 155,
                        height: 155,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xff53B175),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xff53B175,
                              ).withValues(alpha: 0.25),
                              blurRadius: 24,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size: 76,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "Your Order has been\naccepted",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    height: 1.25,
                    color: Color(0xff181725),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  "Your items have been placed and are on\ntheir way to being processed",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                    color: Color(0xff7C7C7C),
                  ),
                ),
                const Spacer(flex: 3),
                SizedBox(
                  width: double.infinity,
                  height: 62,
                  child: CustomButton(
                    text: "Track Order",
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const DialogDcreen(),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 55,
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                        (route) => false,
                      );
                    },
                    child: const Text(
                      "Back to home",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff181725),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ConfettiDot extends StatelessWidget {
  final Color color;
  final double size;

  const _ConfettiDot({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
