import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/datasources/subscription_local_datasource.dart';
import 'data/repositories/subscription_repository_impl.dart';
import 'domain/usecases/get_subscription_status.dart';
import 'presentation/screens/main_screen.dart';
import 'presentation/screens/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Dependency Injection (simplified for this task)
  final prefs = await SharedPreferences.getInstance();
  final dataSource = SubscriptionLocalDataSourceImpl(sharedPreferences: prefs);
  final repository = SubscriptionRepositoryImpl(localDataSource: dataSource);
  final getSubscriptionStatus = GetSubscriptionStatus(repository);
  
  final bool subscribed = await getSubscriptionStatus();
  
  runApp(MyApp(isSubscribed: subscribed));
}

class MyApp extends StatelessWidget {
  final bool isSubscribed;
  const MyApp({super.key, required this.isSubscribed});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Subscription App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: isSubscribed ? const MainScreen() : const OnboardingScreen(),
    );
  }
}
