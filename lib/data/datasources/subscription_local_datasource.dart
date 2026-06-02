import 'package:shared_preferences/shared_preferences.dart';

abstract class SubscriptionLocalDataSource {
  Future<bool> getSubscriptionStatus();
  Future<String?> getSubscriptionType();
  Future<void> cacheSubscription({required bool isSubscribed, String? type});
}

class SubscriptionLocalDataSourceImpl implements SubscriptionLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String _isSubscribedKey = 'is_subscribed';
  static const String _subscriptionTypeKey = 'subscription_type';

  SubscriptionLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<bool> getSubscriptionStatus() async {
    return sharedPreferences.getBool(_isSubscribedKey) ?? false;
  }

  @override
  Future<String?> getSubscriptionType() async {
    return sharedPreferences.getString(_subscriptionTypeKey);
  }

  @override
  Future<void> cacheSubscription({required bool isSubscribed, String? type}) async {
    await sharedPreferences.setBool(_isSubscribedKey, isSubscribed);
    if (type != null) {
      await sharedPreferences.setString(_subscriptionTypeKey, type);
    } else {
      await sharedPreferences.remove(_subscriptionTypeKey);
    }
  }
}
