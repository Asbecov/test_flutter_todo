// ignore: depend_on_referenced_packages
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:todo_test/features/billing/domain/entities/subscription.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';

@freezed
class SubscriptionModel extends Subscription with _$SubscriptionModel {
  const SubscriptionModel._({
    required super.id,
    required super.duration,
    required super.name,
    required super.price,
  }) : super();

  const factory SubscriptionModel({
    required int id,
    required int duration,
    required String name,
    required String price,
  }) = _SubscriptionModel;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionModelFromJson(json);

  @override
  Map<String, dynamic> toJson() =>
      _$SubscriptionModelToJson(this as _SubscriptionModel);
}
