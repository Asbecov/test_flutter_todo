import 'package:dartz/dartz.dart';

import 'package:todo_test/core/failure/failure.dart';

abstract class OnboardingRepository {
  Future<Either<Failure, bool>> isOnboardingCompleted();
  Future<Either<Failure, void>> setOnboardingCompleted();
}
