import '../../domain/repositories/subscription_repository.dart';
import '../datasources/subscription_local_datasource.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionLocalDataSource localDataSource;

  SubscriptionRepositoryImpl({required this.localDataSource});

  @override
  Future<bool> isSubscribed() {
    return localDataSource.getSubscriptionStatus();
  }

  @override
  Future<String?> getSubscriptionType() {
    return localDataSource.getSubscriptionType();
  }

  @override
  Future<void> setSubscription({required bool isSubscribed, String? type}) {
    return localDataSource.cacheSubscription(isSubscribed: isSubscribed, type: type);
  }
}
