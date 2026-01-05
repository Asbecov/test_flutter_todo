abstract class BillingEvent {
  const BillingEvent();
}

class BillingLoadSubscriptions extends BillingEvent {
  const BillingLoadSubscriptions();
}

class BillingSelectPlan extends BillingEvent {
  final String subscriptionId;

  const BillingSelectPlan(this.subscriptionId);
}

class BillingSkipped extends BillingEvent {
  const BillingSkipped();
}
