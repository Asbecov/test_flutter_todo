import 'dart:async';

abstract interface class OnboardingLocalDataSource {
  FutureOr<bool> getOnboardingCompleted();
  FutureOr<void> setOnboardingCompleted();
}
