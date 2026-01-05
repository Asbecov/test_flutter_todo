import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo_test/features/onboarding/data/local_data_source/local_data_source.dart';

class OnboardingLocalDataSourceImpl implements OnboardingLocalDataSource {
  static const String onboardingCompletedKey = 'ONBOARDING_COMPLETED';

  final SharedPreferences sharedPreferences;

  const OnboardingLocalDataSourceImpl({required this.sharedPreferences});

  @override
  bool getOnboardingCompleted() =>
      sharedPreferences.getBool(onboardingCompletedKey) ?? false;

  @override
  Future<void> setOnboardingCompleted() =>
      sharedPreferences.setBool(onboardingCompletedKey, true);
}
