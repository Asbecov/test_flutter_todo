import '../entities/subscription.dart';

abstract class BillingRepository {
  Future<List<Subscription>> getSubscriptions();
  Future<void> subscribe(String subscriptionId);
  Future<Subscription?> getCurrentSubscription();
}
