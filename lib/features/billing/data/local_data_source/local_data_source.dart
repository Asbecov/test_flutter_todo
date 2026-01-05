import 'dart:async';

import 'package:todo_test/features/billing/data/models/subscription_model.dart';

abstract interface class BillingLocalDataSource {
  FutureOr<List<SubscriptionModel>> getSubscriptions();
  FutureOr<void> subscribe(int subscriptionId);
  FutureOr<SubscriptionModel?> getCurrentSubscription();
}
