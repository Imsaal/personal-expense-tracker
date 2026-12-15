# Architecture - Personal Expense Tracker

The app uses a layered architecture with the Provider pattern. Each layer depends only on the layer below it.

## 1. Presentation layer
Flutter screens and widgets: MainNavigationScreen, HomeScreen, TransactionHistoryScreen, StatisticsScreen, SettingsScreen, AddTransactionScreen and the reusable TransactionTile. AppColors and AppCategories give shared colours, icons and category lists. Screens contain no database code and no business calculations.

## 2. State management and business logic layer
TransactionProvider extends ChangeNotifier and is the single source of truth. It keeps the transaction list, calculates balance, income, expenses and monthly totals, groups expenses by category, and stores the theme and currency choice. It calls notifyListeners after every change.

## 3. Data access and model layer
DatabaseHelper is a singleton that opens the SQLite database and provides insert, read, update and delete methods. TransactionModel represents one record and converts to and from a map with toMap and fromMap.

## 4. Local persistent storage
One SQLite file, expense_tracker.db, with one table named transactions (id, title, amount, category, date, type).

## Data flow
Screen -> TransactionProvider -> DatabaseHelper -> SQLite. After a change, TransactionProvider calls notifyListeners and the screens rebuild.

## Folder structure
- lib/main.dart
- lib/models/transaction_model.dart
- lib/database/database_helper.dart
- lib/providers/transaction_provider.dart
- lib/screens/ (six screen files)
- lib/widgets/transaction_tile.dart
- lib/utils/app_colors.dart, app_categories.dart
- test/
- docs/

## Diagrams
architectureDiagram.jpeg, usecaseDiagram.jpeg and classDiagram.jpeg (Figures 3.1 to 3.3 of the report) are stored in this folder.