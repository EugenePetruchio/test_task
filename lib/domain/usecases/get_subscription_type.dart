import '../repositories/subscription_repository.dart';

class GetSubscriptionType {
  final SubscriptionRepository repository;

  GetSubscriptionType(this.repository);

  Future<String?> call() {
    return repository.getSubscriptionType();
  }
}
