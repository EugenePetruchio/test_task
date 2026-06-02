abstract class SubscriptionRepository {
  Future<bool> isSubscribed();
  Future<String?> getSubscriptionType();
  Future<void> setSubscription({required bool isSubscribed, String? type});
}
