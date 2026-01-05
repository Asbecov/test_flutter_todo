import 'package:dartz/dartz.dart';
import 'package:todo_test/core/failure/failure.dart';
import 'package:todo_test/features/billing/domain/entities/subscription.dart';

abstract class BillingRepository {
  Future<Either<Failure, List<Subscription>>> getSubscriptions();
  Future<Either<Failure, void>> subscribe(int subscriptionId);
  Future<Either<Failure, Subscription?>> getCurrentSubscription();
}
