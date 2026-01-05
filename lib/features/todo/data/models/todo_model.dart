// ignore: depend_on_referenced_packages
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:todo_test/features/todo/domain/entities/todo.dart';

part 'todo_model.freezed.dart';
part 'todo_model.g.dart';

@freezed
class TodoModel extends Todo with _$TodoModel {
  const TodoModel._({
    required super.id,
    required super.title,
    super.description,
    super.isCompleted = false,
  }) : super();

  const factory TodoModel({
    required int id,
    required String title,
    String? description,
    required bool isCompleted,
  }) = _TodoModel;

  factory TodoModel.fromJson(Map<String, dynamic> json) =>
      _$TodoModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$TodoModelToJson(this as _TodoModel);
}
