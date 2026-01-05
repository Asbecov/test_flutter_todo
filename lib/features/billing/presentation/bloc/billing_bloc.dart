import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/features/billing/domain/repositories/billing_repository.dart';
import 'package:todo_test/features/billing/presentation/bloc/billing_event.dart';
import 'package:todo_test/features/billing/presentation/bloc/billing_state.dart';

class BillingBloc extends Bloc<BillingEvent, BillingState> {
  final BillingRepository _repository;

  BillingBloc({required BillingRepository repository})
    : _repository = repository,
      super(const BillingState()) {
    on<BillingLoadSubscriptions>(_onLoadSubscriptions);
    on<BillingSelectPlan>(_onSelectPlan);
    on<BillingSkipped>(_onSkipped);
  }

  Future<void> _onLoadSubscriptions(
    BillingLoadSubscriptions event,
    Emitter<BillingState> emit,
  ) async {
    emit(state.copyWith(status: BillingStatus.loading));
    try {
      final subscriptions = await _repository.getSubscriptions();
      emit(
        state.copyWith(
          status: BillingStatus.loaded,
          subscriptions: subscriptions,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: BillingStatus.error, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onSelectPlan(
    BillingSelectPlan event,
    Emitter<BillingState> emit,
  ) async {
    await _repository.subscribe(event.subscriptionId);
    emit(state.copyWith(isCompleted: true));
  }

  void _onSkipped(BillingSkipped event, Emitter<BillingState> emit) {
    emit(state.copyWith(isCompleted: true));
  }
}
