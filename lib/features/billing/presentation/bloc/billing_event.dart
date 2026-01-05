sealed class BillingEvent {
  const BillingEvent();
}

class BillingLoadSubscriptions extends BillingEvent {
  const BillingLoadSubscriptions();
}

class BillingSelectPlan extends BillingEvent {
  final int subscriptionId;

  const BillingSelectPlan(this.subscriptionId);
}

class BillingPayPlan extends BillingEvent {
  final int subscriptionId;

  const BillingPayPlan(this.subscriptionId);
}
