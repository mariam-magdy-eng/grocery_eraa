import 'package:flutter/material.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/Custom_App_Bar.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/bmi_result_model.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/custom_buttom.dart';
import 'package:flutter_application_1_bmi_calc/CustomWidgets/result_cart_widget.dart';

class ResultScreen extends StatelessWidget {
  final double bmi;

  const ResultScreen({super.key, required this.bmi});

  @override
  Widget build(BuildContext context) {
    final resultModel = BmiResultModel(bmi: bmi);

    return Scaffold(
      backgroundColor: const Color(0xFF1C2135),
      appBar: const CustomAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Result',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.55,
                ),
                child: ResultCardWidget(result: resultModel),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomButton(
        title: 'Re - Calculate',
        onPressed: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
