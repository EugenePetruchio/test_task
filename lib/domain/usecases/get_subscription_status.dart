import '../repositories/subscription_repository.dart';

class GetSubscriptionStatus {
  final SubscriptionRepository repository;

  GetSubscriptionStatus(this.repository);

  Future<bool> call() {
    return repository.isSubscribed();
  }
}
