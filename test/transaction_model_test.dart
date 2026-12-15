import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracker/models/transaction_model.dart';

void main() {
  final date = DateTime(2026, 12, 10, 14, 30);

  group('TransactionModel', () {
    test('toMap stores all fields and the date as ISO text', () {
      final tx = TransactionModel(
        id: 1,
        title: 'Lunch',
        amount: 500,
        category: 'Food',
        date: date,
        type: 'Expense',
      );

      final map = tx.toMap();

      expect(map['id'], 1);
      expect(map['title'], 'Lunch');
      expect(map['amount'], 500);
      expect(map['category'], 'Food');
      expect(map['date'], date.toIso8601String());
      expect(map['type'], 'Expense');
    });

    test('fromMap rebuilds the same transaction (round trip)', () {
      final original = TransactionModel(
        id: 7,
        title: 'Salary',
        amount: 50000.5,
        category: 'Income',
        date: date,
        type: 'Income',
      );

      final copy = TransactionModel.fromMap(original.toMap());

      expect(copy.id, original.id);
      expect(copy.title, original.title);
      expect(copy.amount, original.amount);
      expect(copy.category, original.category);
      expect(copy.date, original.date);
      expect(copy.type, original.type);
    });

    test('fromMap converts a whole-number amount to double', () {
      final tx = TransactionModel.fromMap({
        'id': 2,
        'title': 'Bus',
        'amount': 100,
        'category': 'Transport',
        'date': date.toIso8601String(),
        'type': 'Expense',
      });

      expect(tx.amount, isA<double>());
      expect(tx.amount, 100.0);
    });

    test('id can be null for a new transaction', () {
      final tx = TransactionModel(
        title: 'Coffee',
        amount: 0.01,
        category: 'Food',
        date: date,
        type: 'Expense',
      );

      expect(tx.id, isNull);
      expect(tx.toMap()['id'], isNull);
    });
  });
}
