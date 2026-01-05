import 'package:todo_test/features/onboarding/domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  @override
  Future<bool> isOnboardingCompleted() async {
    // TODO: Implement with shared preferences or local storage
    return false;
  }

  @override
  Future<void> setOnboardingCompleted() async {
    // TODO: Implement with shared preferences or local storage
  }
}
