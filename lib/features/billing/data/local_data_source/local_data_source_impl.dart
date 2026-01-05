import 'package:shared_preferences/shared_preferences.dart';

import 'package:todo_test/features/billing/data/local_data_source/local_data_source.dart';
import 'package:todo_test/features/billing/data/models/subscription_model.dart';

class BillingLocalDataSourceImpl implements BillingLocalDataSource {
  static const String _currentSubscriptionKey = 'current_subscription';

  final SharedPreferences _sharedPreferences;

  const BillingLocalDataSourceImpl({
    required SharedPreferences sharedPreferences,
  }) : _sharedPreferences = sharedPreferences;

  @override
  List<SubscriptionModel> getSubscriptions() {
    return const [
      SubscriptionModel(id: 1, duration: 1, name: 'Monthly', price: '9.99'),
      SubscriptionModel(id: 2, duration: 12, name: 'Yearly', price: '99.99'),
    ];
  }

  @override
  Future<void> subscribe(int subscriptionId) async {
    final List<SubscriptionModel> subscriptions = getSubscriptions();
    final SubscriptionModel selectedSubscription = subscriptions.firstWhere(
      (sub) => sub.id == subscriptionId,
      orElse: () => throw Exception('Subscription not found'),
    );

    await _sharedPreferences.setInt(
      _currentSubscriptionKey,
      selectedSubscription.id,
    );
  }

  @override
  Future<SubscriptionModel?> getCurrentSubscription() async {
    final int? subscriptionId = _sharedPreferences.getInt(
      _currentSubscriptionKey,
    );
    if (subscriptionId == null) {
      return null;
    }

    final List<SubscriptionModel> subscriptions = getSubscriptions();
    return subscriptions.firstWhere(
      (sub) => sub.id == subscriptionId,
      orElse: () => throw Exception('Subscription not found'),
    );
  }
}
