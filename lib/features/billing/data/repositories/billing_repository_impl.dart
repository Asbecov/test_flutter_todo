import 'package:todo_test/features/billing/domain/entities/subscription.dart';
import 'package:todo_test/features/billing/domain/repositories/billing_repository.dart';

class BillingRepositoryImpl implements BillingRepository {
  @override
  Future<List<Subscription>> getSubscriptions() async {
    // TODO: Implement with actual API or local data
    return const [
      Subscription(id: '1', name: 'Free', price: 0, isActive: true),
      Subscription(id: '2', name: 'Pro', price: 9.99, isActive: false),
      Subscription(id: '3', name: 'Premium', price: 19.99, isActive: false),
    ];
  }

  @override
  Future<void> subscribe(String subscriptionId) async {
    // TODO: Implement subscription logic
  }

  @override
  Future<Subscription?> getCurrentSubscription() async {
    // TODO: Implement with actual storage
    return const Subscription(id: '1', name: 'Free', price: 0, isActive: true);
  }
}
