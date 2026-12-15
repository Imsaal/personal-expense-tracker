import 'package:flutter/material.dart';

class AppColors {
  static const Color navyBlue = Color(0xFF1A237E);
  static const Color purple = Color(0xFF6A1B9A);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGrey = Color(0xFFF4F6F9);
}

class AppCategories {
  static const List<String> expenseCategories = [
    'Food',
    'Shopping',
    'Transportation',
    'Education',
    'Entertainment',
    'Bills',
    'Other',
  ];

  static const List<String> incomeCategories = [
    'Salary',
    'Business',
    'Freelancing',
    'Allowance',
    'Other',
  ];

  static IconData getIcon(String category) {
    switch (category) {
      case 'Food':
        return Icons.restaurant;
      case 'Shopping':
        return Icons.shopping_bag;
      case 'Transportation':
        return Icons.directions_car;
      case 'Education':
        return Icons.school;
      case 'Entertainment':
        return Icons.movie;
      case 'Bills':
        return Icons.receipt_long;
      case 'Salary':
        return Icons.account_balance_wallet;
      case 'Business':
        return Icons.store;
      case 'Freelancing':
        return Icons.laptop_mac;
      case 'Allowance':
        return Icons.card_giftcard;
      default:
        return Icons.category;
    }
  }

  static Color getColor(String category) {
    switch (category) {
      case 'Food':
        return Colors.orange;
      case 'Shopping':
        return Colors.pink;
      case 'Transportation':
        return Colors.blue;
      case 'Education':
        return Colors.indigo;
      case 'Entertainment':
        return Colors.purple;
      case 'Bills':
        return Colors.teal;
      case 'Salary':
        return Colors.green;
      case 'Business':
        return Colors.cyan;
      case 'Freelancing':
        return Colors.deepPurple;
      case 'Allowance':
        return Colors.amber;
      default:
        return Colors.blueGrey;
    }
  }
}