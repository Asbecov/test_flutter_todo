import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:todo_test/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:todo_test/features/onboarding/presentation/bloc/onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final OnboardingRepository _repository;

  OnboardingBloc({required OnboardingRepository repository})
    : _repository = repository,
      super(const OnboardingState()) {
    on<OnboardingPageChanged>(_onPageChanged);
    on<OnboardingCompleted>(_onCompleted);
  }

  void _onPageChanged(
    OnboardingPageChanged event,
    Emitter<OnboardingState> emit,
  ) {
    emit(state.copyWith(currentPage: event.page));
  }

  Future<void> _onCompleted(
    OnboardingCompleted event,
    Emitter<OnboardingState> emit,
  ) async {
    await _repository.setOnboardingCompleted();
    emit(state.copyWith(isCompleted: true));
  }
}
