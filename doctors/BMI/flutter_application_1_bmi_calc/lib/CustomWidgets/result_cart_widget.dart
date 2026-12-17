import 'package:flutter/material.dart';
import 'bmi_result_model.dart'; // تأكدي من مسار الملف عندك

class ResultCardWidget extends StatelessWidget {
  final BmiResultModel result;

  const ResultCardWidget({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      decoration: BoxDecoration(
        color: const Color(0xFF24263B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            result.status,
            style: TextStyle(
              color: result.statusColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            result.formattedBmi,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 72,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            result.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF8B8C9E),
              fontSize: 18,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
