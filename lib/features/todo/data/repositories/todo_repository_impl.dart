import 'package:dartz/dartz.dart';

import 'package:todo_test/core/failure/failure.dart';
import 'package:todo_test/features/todo/data/local_data_source/local_data_source.dart';
import 'package:todo_test/features/todo/data/models/todo_model.dart';
import 'package:todo_test/features/todo/domain/entities/todo.dart';
import 'package:todo_test/features/todo/domain/repositories/todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final TodoLocalDataSource _localDataSource;

  const TodoRepositoryImpl({required TodoLocalDataSource localDataSource})
    : _localDataSource = localDataSource;

  @override
  Future<Either<Failure, TodoModel>> addTodo(
    String title,
    String? description,
  ) async {
    try {
      final TodoModel todo = TodoModel(
        id: 0,
        title: title,
        description: description,
        isCompleted: false,
      );
      final TodoModel newTodo = await _localDataSource.addTodo(todo);
      return Right(newTodo);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTodo(int id) async {
    try {
      await _localDataSource.deleteTodo(id);
      return Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Todo>>> getTodos() async {
    try {
      final List<TodoModel> todos = await _localDataSource.getTodos();
      return Future.value(Right(todos));
    } catch (e) {
      return Future.value(Left(CacheFailure(e.toString())));
    }
  }

  @override
  Future<Either<Failure, TodoModel>> toggleTodoStatus(int id) async {
    try {
      final TodoModel updatedTodo = await _localDataSource.toggleTodoStatus(id);
      return Right(updatedTodo);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
