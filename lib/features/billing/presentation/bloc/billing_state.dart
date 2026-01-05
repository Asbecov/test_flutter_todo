// ignore: depend_on_referenced_packages
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:todo_test/features/billing/domain/entities/subscription.dart';

part 'billing_state.freezed.dart';

enum BillingStatus { initial, loading, loaded, subscribing, subscribed, error }

@freezed
class BillingState with _$BillingState {
  @override
  final BillingStatus status;
  @override
  final List<Subscription> subscriptions;
  @override
  final Subscription? currentSubscription;
  @override
  final int? selectedId;
  @override
  final String? errorMessage;

  const BillingState({
    this.status = BillingStatus.initial,
    this.subscriptions = const [],
    this.selectedId,
    this.currentSubscription,
    this.errorMessage,
  });

  double get currentPrice {
    if (selectedId == null) return 0;
    return double.tryParse(subscriptions[selectedId!].price) ?? 0;
  }

  int? get savingsPercentage {
    if (selectedId == null) return null;
    final List<double> monthlyPrices = subscriptions
        .map((sub) => (double.tryParse(sub.price) ?? 0) / sub.duration)
        .toList();

    final double maxPrice = monthlyPrices.isNotEmpty
        ? monthlyPrices.reduce((a, b) => a > b ? a : b)
        : 0;

    final double selectedPrice =
        (double.tryParse(subscriptions[selectedId!].price) ?? 0) /
        subscriptions[selectedId!].duration;

    if (maxPrice > selectedPrice) {
      final savings = (1 - (selectedPrice / maxPrice)) * 100;
      return savings.round();
    }
    return null;
  }

  double? get savingsAmount {
    if (selectedId == null) return null;
    final List<double> monthlyPrices = subscriptions
        .map((sub) => (double.tryParse(sub.price) ?? 0) / sub.duration)
        .toList();

    final double maxPrice = monthlyPrices.isNotEmpty
        ? monthlyPrices.reduce((a, b) => a > b ? a : b)
        : 0;

    final double selectedPrice =
        (double.tryParse(subscriptions[selectedId!].price) ?? 0) /
        subscriptions[selectedId!].duration;

    if (maxPrice > selectedPrice) {
      final savings = maxPrice - selectedPrice;
      return savings;
    }
    return null;
  }

  Subscription? get selectedPlan {
    return selectedId != null ? subscriptions[selectedId!] : null;
  }

  bool get hasSubscription => currentSubscription != null;
  bool get isCompleted => status == BillingStatus.subscribed;
}
