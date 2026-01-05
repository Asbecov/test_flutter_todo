import 'package:todo_test/features/billing/domain/entities/subscription.dart';

enum BillingStatus { initial, loading, loaded, error }

class BillingState {
  final BillingStatus status;
  final List<Subscription> subscriptions;
  final String? errorMessage;
  final bool isCompleted;

  const BillingState({
    this.status = BillingStatus.initial,
    this.subscriptions = const [],
    this.errorMessage,
    this.isCompleted = false,
  });

  BillingState copyWith({
    BillingStatus? status,
    List<Subscription>? subscriptions,
    String? errorMessage,
    bool? isCompleted,
  }) {
    return BillingState(
      status: status ?? this.status,
      subscriptions: subscriptions ?? this.subscriptions,
      errorMessage: errorMessage ?? this.errorMessage,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
