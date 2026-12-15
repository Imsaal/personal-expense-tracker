# Test Plan - Personal Expense Tracker

Project: CSE325 Semester Project. Test cases are taken from Chapter 6 of the project report. Status is filled in after running each case (Pass/Fail, date).

## Test levels

- Unit testing: TransactionModel, TransactionProvider calculations, category helpers (flutter_test)
- Database testing: insert, read, update, delete in DatabaseHelper (flutter_test with sqflite_common_ffi)
- Widget testing: form validation messages, tile display, navigation
- System/manual testing: full scenarios on an emulator or phone

## 1. Normal operations

| ID | Test case | Steps / input | Expected result | Status |
| --- | --- | --- | --- | --- |
| TC-01 | Add an expense | Title "Lunch", amount 450, category Food, today's date, type expense. Press save. | Record is saved. It appears on the home and history screens. Total expenses increase by 450. | [ ] |
| TC-02 | Add an income | Title "Salary", amount 50000, category Salary, type income. Press save. | Record is saved. Total income and balance increase by 50000. | [ ] |
| TC-03 | Balance calculation | Add income 1000 and expense 400. | Balance shows 600. | [ ] |
| TC-04 | Edit a transaction | Open edit on "Lunch", change the amount to 500, save. | The same record shows 500. No new record is created. Totals update. | [ ] |
| TC-05 | Delete with confirmation | Press delete on a transaction and confirm. | Record disappears from the list and the database. Totals update. | [ ] |
| TC-06 | Cancel delete | Press delete and choose cancel. | Record stays in the list. | [ ] |
| TC-07 | Data persists after restart | Add two transactions, close the app completely and open it again. | Both transactions are still shown with the same totals. | [ ] |
| TC-08 | Search by text | Type "lun" in the search box. | Only transactions whose title or category matches are shown. | [ ] |
| TC-09 | Filter by income | Select the income filter. | Only income transactions are listed. | [ ] |
| TC-10 | Filter by expense | Select the expense filter. | Only expense transactions are listed. | [ ] |
| TC-11 | Statistics chart | Add expenses in Food (300) and Transport (100), open statistics. | Pie chart shows two sections with 75 percent and 25 percent and the right amounts. | [ ] |
| TC-12 | Switch currency | Change the currency from PKR to USD in settings. | All amounts across all screens use the USD format. | [ ] |
| TC-13 | Dark mode | Turn on dark mode. | All screens use the dark theme with readable text. | [ ] |
| TC-14 | Bottom navigation | Tap each of the four navigation items. | The matching screen opens each time. | [ ] |
| TC-15 | Current month expenses | Add one expense this month and one dated last month. | Current month expenses include only the first one. | [ ] |
| TC-16 | View About information | Open About in settings. | App name and version are shown. | [ ] |

## 2. Boundary conditions

| ID | Test case | Steps / input | Expected result | Status |
| --- | --- | --- | --- | --- |
| TC-17 | Smallest valid amount | Amount 0.01. | Record is saved and shown correctly. | [ ] |
| TC-18 | Amount equal to zero | Amount 0. | Form refuses to save and shows an error. | [ ] |
| TC-19 | Very large amount | Amount 99999999. | Record is saved and amounts are displayed without breaking the layout. | [ ] |
| TC-20 | Many decimal places | Amount 10.12345. | Value is accepted or rounded in a consistent way and shown correctly. | [ ] |
| TC-21 | Long title | Title with 150 characters. | Record is saved. The tile shortens the text without overflow errors. | [ ] |
| TC-22 | Empty list | Open the app with no transactions. | Home shows zero totals. History and statistics show an empty-state message, not an error. | [ ] |
| TC-23 | Date at month change | Add an expense on the last day of the previous month. | It is not counted in the current month expenses. | [ ] |
| TC-24 | Large number of records | Insert 2000 records. | The list and totals still load within about one second. | [ ] |

## 3. Invalid inputs

| ID | Test case | Steps / input | Expected result | Status |
| --- | --- | --- | --- | --- |
| TC-25 | Empty title | Leave title empty and save. | Validation message appears. Nothing is saved. | [ ] |
| TC-26 | Empty amount | Leave amount empty and save. | Validation message appears. Nothing is saved. | [ ] |
| TC-27 | Negative amount | Amount -50. | Validation message appears. Nothing is saved. | [ ] |
| TC-28 | Letters in amount | Amount "abc". | Validation message appears. Nothing is saved. | [ ] |
| TC-29 | No category selected | Fill all fields except category. | Validation message appears. Nothing is saved. | [ ] |
| TC-30 | Title with only spaces | Title "   ". | Treated as empty. Validation message appears. | [ ] |

## 4. Concurrency and failure scenarios

| ID | Test case | Steps / input | Expected result | Status |
| --- | --- | --- | --- | --- |
| TC-31 | Many inserts at once | Run 20 insert calls together with Future.wait, then read the table. | Exactly 20 rows with 20 different ids. Total equals the sum of the amounts. | [ ] |
| TC-32 | Double tap on Save | Tap Save twice quickly on a valid form. | Only one record is created. | [ ] |
| TC-33 | Delete while list refreshes | Delete a transaction while the list is reloading. | The right record is removed. It does not reappear. | [ ] |
| TC-34 | Database insert fails | Simulate an exception in insertTransaction. | A clear error message is shown. App does not crash. List is unchanged. | [ ] |
| TC-35 | Database read fails at startup | Simulate an exception in getAllTransactions. | Error message is shown. Loading indicator stops. App does not crash. | [ ] |
| TC-36 | Database update fails | Simulate an exception in updateTransaction. | Error message is shown. List still matches the database. No duplicate record. | [ ] |
| TC-37 | Restart after rapid changes | Add, edit and delete several records quickly, then restart the app. | Stored data matches the last state shown before closing. | [ ] |
| TC-38 | Change settings while editing | Change currency or theme while the edit screen is open. | Amounts use one consistent format. No errors. | [ ] |

## Summary

| Category | Total | Passed | Failed |
| --- | --- | --- | --- |
| Normal operations | 16 | | |
| Boundary conditions | 8 | | |
| Invalid inputs | 6 | | |
| Concurrency and failure | 8 | | |
| **Total** | **38** | | |
