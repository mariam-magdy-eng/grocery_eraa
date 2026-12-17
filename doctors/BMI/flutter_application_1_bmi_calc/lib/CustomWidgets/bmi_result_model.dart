import 'package:flutter/material.dart';

class BmiResultModel {
  final double bmi;

  const BmiResultModel({required this.bmi});

  String get formattedBmi => bmi.toStringAsFixed(1);

  String get status {
    if (bmi < 18.5) {
      return 'Underweight';
    } else if (bmi < 25) {
      return 'Normal';
    } else if (bmi < 30) {
      return 'Overweight';
    } else {
      return 'Obese';
    }
  }

  Color get statusColor {
    if (bmi < 18.5) {
      return Colors.amber;
    } else if (bmi < 25) {
      return const Color(0xFF22E584);
    } else if (bmi < 30) {
      return Colors.orange;
    } else {
      return const Color(0xFFE83D67);
    }
  }

  String get description {
    if (bmi < 18.5) {
      return 'You Have a Lower than Normal Body Weight. Try to eat more.';
    } else if (bmi < 25) {
      return 'You Have a Normal Body Weight, Good Job.';
    } else if (bmi < 30) {
      return 'You Have a Higher than Normal Body Weight. Try to exercise more.';
    } else {
      return 'You Have a Much Higher than Normal Body Weight. Consider consulting a doctor.';
    }
  }
}
