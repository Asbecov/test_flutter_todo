import 'package:dartz/dartz.dart';

import 'package:todo_test/core/failure/failure.dart';
import 'package:todo_test/features/todo/domain/entities/todo.dart';

abstract interface class TodoRepository {
  Future<Either<Failure, List<Todo>>> getTodos();
  Future<Either<Failure, Todo>> addTodo(String title, String? description);
  Future<Either<Failure, void>> deleteTodo(int id);
  Future<Either<Failure, Todo>> toggleTodoStatus(int id);
}
