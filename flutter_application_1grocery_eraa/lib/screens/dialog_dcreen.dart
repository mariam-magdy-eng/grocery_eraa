import 'package:flutter/material.dart';
import 'package:flutter_application_1grocery_eraa/custom_widgets/sign_log_custom.dart';
import 'package:flutter_application_1grocery_eraa/screens/home_screen.dart';

class DialogDcreen extends StatelessWidget {
  const DialogDcreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 364,
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
      decoration: BoxDecoration(
        color: const Color(0xffFFFFFF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: SingleChildScrollView(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 222,
                    height: 222,
                    child: Image.asset("assets/bag.png", fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Oops! Order Failed",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff181725),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Something went terribly wrong.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 62,
                    child: CustomButton(
                      text: "Please Try Again",
                      onTap: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 55,
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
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
            Positioned(
              top: 0,
              left: 0,
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.close,
                  color: Color(0xff181725),
                  size: 24,
                ),
                tooltip: "Close",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
