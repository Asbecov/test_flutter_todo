import 'package:dartz/dartz.dart';

import 'package:todo_test/core/failure/failure.dart';

import 'package:todo_test/features/onboarding/data/local_data_source/local_data_source.dart';
import 'package:todo_test/features/onboarding/domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  final OnboardingLocalDataSource _localDataSource;

  const OnboardingRepositoryImpl({
    required OnboardingLocalDataSource localDataSource,
  }) : _localDataSource = localDataSource;

  @override
  Future<Either<Failure, bool>> isOnboardingCompleted() async {
    try {
      final bool completed = await _localDataSource.getOnboardingCompleted();
      return Future.value(Right(completed));
    } catch (e) {
      return Future.value(Left(CacheFailure(e.toString())));
    }
  }

  @override
  Future<Either<Failure, void>> setOnboardingCompleted() async {
    try {
      await _localDataSource.setOnboardingCompleted();
      return Right(null);
    } catch (e) {
      return Future.value(Left(CacheFailure(e.toString())));
    }
  }
}
