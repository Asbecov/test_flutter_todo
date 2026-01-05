import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/features/billing/domain/entities/subscription.dart';
import 'package:todo_test/features/billing/domain/repositories/billing_repository.dart';
import 'package:todo_test/features/billing/presentation/bloc/billing_event.dart';
import 'package:todo_test/features/billing/presentation/bloc/billing_state.dart';

class BillingBloc extends Bloc<BillingEvent, BillingState> {
  final BillingRepository _repository;

  BillingBloc({required BillingRepository repository})
    : _repository = repository,
      super(const BillingState()) {
    on<BillingLoadSubscriptions>(_onLoadSubscriptions);
    on<BillingPayPlan>(_onPayPlan);
    on<BillingSelectPlan>(_onSelectPlan);
  }

  Future<void> _onLoadSubscriptions(
    BillingLoadSubscriptions event,
    Emitter<BillingState> emit,
  ) async {
    emit(state.copyWith(status: BillingStatus.loading, errorMessage: null));

    final subscriptionsResult = await _repository.getSubscriptions();
    final currentResult = await _repository.getCurrentSubscription();

    subscriptionsResult.fold(
      (failure) => emit(
        state.copyWith(
          status: BillingStatus.error,
          errorMessage: 'Failed to load subscriptions',
        ),
      ),
      (subscriptions) {
        currentResult.fold(
          (failure) => emit(
            state.copyWith(
              status: BillingStatus.loaded,
              subscriptions: subscriptions,
              selectedId: 0,
            ),
          ),
          (current) => emit(
            state.copyWith(
              status: BillingStatus.loaded,
              subscriptions: subscriptions,
              currentSubscription: current,
              selectedId: 0,
            ),
          ),
        );
      },
    );
  }

  void _onSelectPlan(BillingSelectPlan event, Emitter<BillingState> emit) {
    emit(state.copyWith(selectedId: event.subscriptionId));
  }

  Future<void> _onPayPlan(
    BillingPayPlan event,
    Emitter<BillingState> emit,
  ) async {
    print('Attempting to subscribe to plan ID: ${event.subscriptionId}');
    emit(state.copyWith(status: BillingStatus.subscribing, errorMessage: null));

    final result = await _repository.subscribe(event.subscriptionId);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BillingStatus.error,
          errorMessage: 'Failed to subscribe',
        ),
      ),
      (_) {
        final Subscription? selectedPlan = state.subscriptions
            .where((s) => s.id == event.subscriptionId)
            .firstOrNull;
        emit(
          state.copyWith(
            status: BillingStatus.subscribed,
            currentSubscription: selectedPlan ?? state.subscriptions.first,
          ),
        );
      },
    );
  }
}
