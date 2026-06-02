import 'package:flutter/material.dart';
import 'package:hamro_bazar/model/category.dart';

class Expenses {
  final Category category;
  final double amount;
  final DateTime dateTime;

  Expenses({
    required this.dateTime,
    required this.amount,
    required this.category,
  });
}
