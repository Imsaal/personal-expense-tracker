
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../database/database_helper.dart';
import '../models/transaction_model.dart';

class TransactionProvider extends ChangeNotifier {
  List<TransactionModel> _transactions = [];

  bool _isLoading = false;
  bool _isDarkMode = false;
  String _currency = 'PKR';

  // Getters
  List<TransactionModel> get transactions => _transactions;
  bool get isLoading => _isLoading;
  bool get isDarkMode => _isDarkMode;
  String get currency => _currency;

  // Load initial data
  Future<void> loadInitialData() async {
    await fetchTransactions();
  }

  // Fetch all transactions
  Future<void> fetchTransactions() async {
    _isLoading = true;
    notifyListeners();

    try {
      _transactions =
      await DatabaseHelper.instance.getAllTransactions();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add transaction
  Future<void> addTransaction(TransactionModel transaction) async {
    await DatabaseHelper.instance.insertTransaction(transaction);
    await fetchTransactions();
  }

  // Update transaction
  Future<void> updateTransaction(TransactionModel transaction) async {
    await DatabaseHelper.instance.updateTransaction(transaction);
    await fetchTransactions();
  }

  // Delete transaction
  Future<void> deleteTransaction(int id) async {
    await DatabaseHelper.instance.deleteTransaction(id);
    await fetchTransactions();
  }

  // Toggle dark mode
  void toggleTheme(bool isDark) {
    _isDarkMode = isDark;
    notifyListeners();
  }

  // Change currency
  void setCurrency(String newCurrency) {
    _currency = newCurrency;
    notifyListeners();
  }

  // Format amount
  String formatAmount(double amount) {
    final symbol = _currency == 'PKR' ? 'Rs. ' : '\$';
    final formatter = NumberFormat('#,##0.##');

    return '$symbol${formatter.format(amount)}';
  }

  // Calculate total income
  double get totalIncome {
    return _transactions
        .where((tx) => tx.type == 'Income')
        .fold(0.0, (sum, tx) => sum + tx.amount);
  }

  // Calculate total expenses
  double get totalExpenses {
    return _transactions
        .where((tx) => tx.type == 'Expense')
        .fold(0.0, (sum, tx) => sum + tx.amount);
  }

  // Calculate balance
  double get totalBalance => totalIncome - totalExpenses;

  // Calculate current month expenses
  double get currentMonthExpenses {
    final now = DateTime.now();

    return _transactions
        .where((tx) =>
    tx.type == 'Expense' &&
        tx.date.year == now.year &&
        tx.date.month == now.month)
        .fold(0.0, (sum, tx) => sum + tx.amount);
  }

  // Calculate expenses by category
  Map<String, double> get expensesByCategory {
    final Map<String, double> data = {};

    for (final tx in _transactions) {
      if (tx.type == 'Expense') {
        data[tx.category] =
            (data[tx.category] ?? 0) + tx.amount;
      }
    }

    return data;
  }
}
