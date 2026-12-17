import 'package:flutter/material.dart';

class CounterCardModel {
  final String title;
  final int value;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  CounterCardModel({
    required this.title,
    required this.value,
    required this.onIncrement,
    required this.onDecrement,
  });
}
