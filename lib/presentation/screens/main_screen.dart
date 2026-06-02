import 'package:flutter/material.dart';
import '../../domain/usecases/set_subscription_status.dart';
import '../../domain/usecases/get_subscription_type.dart';
import '../../data/repositories/subscription_repository_impl.dart';
import '../../data/datasources/subscription_local_datasource.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  Future<void> _showSubscriptionInfo(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final dataSource = SubscriptionLocalDataSourceImpl(sharedPreferences: prefs);
    final repository = SubscriptionRepositoryImpl(localDataSource: dataSource);
    final getSubscriptionType = GetSubscriptionType(repository);
    
    final type = await getSubscriptionType();
    
    if (context.mounted) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Информация о подписке'),
          content: Text('Тип вашей подписки: ${type ?? "Неизвестно"}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    final dataSource = SubscriptionLocalDataSourceImpl(sharedPreferences: prefs);
    final repository = SubscriptionRepositoryImpl(localDataSource: dataSource);
    final setSubscribed = SetSubscriptionStatus(repository);
    
    await setSubscribed(isSubscribed: false);
    
    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Главный экран'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => _showSubscriptionInfo(context),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, size: 80, color: Colors.green),
            const SizedBox(height: 16),
            const Text('Контент для подписчиков'),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => _logout(context),
              child: const Text('Сбросить подписку (для теста)'),
            ),
          ],
        ),
      ),
    );
  }
}
