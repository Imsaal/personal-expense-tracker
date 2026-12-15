import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import '../utils/app_constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Appearance Card
          Card(
            child: SwitchListTile(
              secondary: const Icon(
                Icons.dark_mode_outlined,
                color: AppColors.purple,
              ),
              title: const Text(
                'Dark Mode',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text('Switch between Light and Dark themes'),
              value: provider.isDarkMode,
              activeColor: AppColors.purple,
              onChanged: (value) {
                provider.toggleTheme(value);
              },
            ),
          ),
          const SizedBox(height: 12),

          // Currency Card
          Card(
            child: ListTile(
              leading: const Icon(
                Icons.currency_exchange,
                color: AppColors.navyBlue,
              ),
              title: const Text(
                'Currency',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                provider.currency == 'PKR'
                    ? 'PKR - Pakistani Rupees'
                    : 'USD - US Dollars',
              ),
              trailing: DropdownButton<String>(
                value: provider.currency,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(value: 'PKR', child: Text('PKR (Rs.)')),
                  DropdownMenuItem(value: 'USD', child: Text('USD (\$)')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    provider.setCurrency(value);
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 12),

          // About Application Card
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.info_outline,
                    color: AppColors.purple,
                  ),
                  title: const Text(
                    'About Application',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: const Text('Learn more about this app'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'Personal Expense Tracker',
                      applicationVersion: '1.0.0',
                      applicationIcon: const Icon(
                        Icons.account_balance_wallet,
                        size: 40,
                        color: AppColors.navyBlue,
                      ),
                      children: const [
                        Text(
                          'A clean, offline-first Personal Expense Tracker built with Flutter, Dart, Provider, and SQLite to help track daily income and expenses efficiently.',
                        ),
                      ],
                    );
                  },
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(
                    Icons.verified_outlined,
                    color: AppColors.navyBlue,
                  ),
                  title: Text(
                    'App Version',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: Text(
                    'v1.0.0',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}