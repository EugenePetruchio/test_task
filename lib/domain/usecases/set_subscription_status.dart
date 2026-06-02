import '../repositories/subscription_repository.dart';

class SetSubscriptionStatus {
  final SubscriptionRepository repository;

  SetSubscriptionStatus(this.repository);

  Future<void> call({required bool isSubscribed, String? type}) {
    return repository.setSubscription(isSubscribed: isSubscribed, type: type);
  }
}
