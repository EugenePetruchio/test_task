import 'package:flutter/material.dart';
import '../../domain/usecases/set_subscription_status.dart';
import '../../data/repositories/subscription_repository_impl.dart';
import '../../data/datasources/subscription_local_datasource.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'main_screen.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  String selectedOption = 'Month';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Выбор подписки')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Выберите тарифный план',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            RadioListTile<String>(
              title: const Text('Месяц - 9.99\$'),
              value: 'Month',
              groupValue: selectedOption,
              onChanged: (value) {
                setState(() => selectedOption = value!);
              },
            ),
            RadioListTile<String>(
              title: const Text('Год - 89.99\$ (скидка)'),
              value: 'Year',
              groupValue: selectedOption,
              onChanged: (value) {
                setState(() => selectedOption = value!);
              },
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () async {
                final prefs = await SharedPreferences.getInstance();
                final dataSource = SubscriptionLocalDataSourceImpl(sharedPreferences: prefs);
                final repository = SubscriptionRepositoryImpl(localDataSource: dataSource);
                final setSubscribed = SetSubscriptionStatus(repository);
                
                await setSubscribed(isSubscribed: true, type: selectedOption);

                if (mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (context) => const MainScreen()),
                    (route) => false,
                  );
                }
              },
              child: const Text('Продолжить'),
            ),
          ],
        ),
      ),
    );
  }
}
