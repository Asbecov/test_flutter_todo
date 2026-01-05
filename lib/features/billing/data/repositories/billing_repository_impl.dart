import 'package:dartz/dartz.dart';

import 'package:todo_test/core/failure/failure.dart';

import 'package:todo_test/features/billing/data/local_data_source/local_data_source.dart';
import 'package:todo_test/features/billing/data/models/subscription_model.dart';

import 'package:todo_test/features/billing/domain/repositories/billing_repository.dart';

class BillingRepositoryImpl implements BillingRepository {
  final BillingLocalDataSource _localDataSource;

  const BillingRepositoryImpl({required BillingLocalDataSource localDataSource})
    : _localDataSource = localDataSource;

  @override
  Future<Either<Failure, List<SubscriptionModel>>> getSubscriptions() async {
    try {
      final List<SubscriptionModel> subscriptions = await _localDataSource
          .getSubscriptions();
      return Right(subscriptions);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> subscribe(int subscriptionId) async {
    try {
      await _localDataSource.subscribe(subscriptionId);
      return Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, SubscriptionModel?>> getCurrentSubscription() async {
    try {
      final SubscriptionModel? subscription = await _localDataSource
          .getCurrentSubscription();
      return Right(subscription);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
