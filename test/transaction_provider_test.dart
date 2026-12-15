import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker/Providers/transaction_provider.dart';

void main() {
  group('TransactionProvider initial state', () {
    test('starts empty with zero totals', () {
      final provider = TransactionProvider();

      expect(provider.transactions, isEmpty);
      expect(provider.isLoading, false);
      expect(provider.totalIncome, 0.0);
      expect(provider.totalExpenses, 0.0);
      expect(provider.totalBalance, 0.0);
      expect(provider.currentMonthExpenses, 0.0);
      expect(provider.expensesByCategory, isEmpty);
    });

    test('default settings are light theme and PKR', () {
      final provider = TransactionProvider();

      expect(provider.isDarkMode, false);
      expect(provider.currency, 'PKR');
    });
  });

  group('TransactionProvider settings', () {
    test('toggleTheme changes the theme and notifies listeners', () {
      final provider = TransactionProvider();
      var notified = 0;
      provider.addListener(() => notified++);

      provider.toggleTheme(true);

      expect(provider.isDarkMode, true);
      expect(notified, 1);
    });

    test('setCurrency changes the currency and notifies listeners', () {
      final provider = TransactionProvider();
      var notified = 0;
      provider.addListener(() => notified++);

      provider.setCurrency('USD');

      expect(provider.currency, 'USD');
      expect(notified, 1);
    });
  });

  group('TransactionProvider formatAmount', () {
    test('formats PKR with Rs. prefix and thousands separator', () {
      final provider = TransactionProvider();

      expect(provider.formatAmount(1500), 'Rs. 1,500');
      expect(provider.formatAmount(1234.5), 'Rs. 1,234.5');
    });

    test('formats small boundary amount', () {
      final provider = TransactionProvider();

      expect(provider.formatAmount(0.01), 'Rs. 0.01');
    });

    test('uses dollar sign after switching currency', () {
      final provider = TransactionProvider();
      provider.setCurrency('USD');

      expect(provider.formatAmount(1500), r'$1,500');
    });
  });
}
