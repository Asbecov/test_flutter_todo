import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_test/features/onboarding/domain/repositories/onboarding_repository.dart';
import 'package:todo_test/features/onboarding/presentation/bloc/onboarding_event.dart';
import 'package:todo_test/features/onboarding/presentation/bloc/onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final OnboardingRepository _repository;

  OnboardingBloc({required OnboardingRepository repository})
    : _repository = repository,
      super(const OnboardingState()) {
    on<OnboardingNextPage>(_onNextPage);
    on<OnboardingCompleted>(_onCompleted);
  }

  void _onNextPage(OnboardingNextPage event, Emitter<OnboardingState> emit) {
    final nextPage = state.currentPage + 1;
    emit(state.copyWith(currentPage: nextPage, errorMessage: null));
  }

  void _onCompleted(
    OnboardingCompleted event,
    Emitter<OnboardingState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _repository.setOnboardingCompleted();

    result.fold(
      (failure) =>
          emit(state.copyWith(errorMessage: 'Failed to complete onboarding')),
      (_) => emit(state.copyWith(isCompleted: true, isLoading: false)),
    );
  }
}
