import 'dart:async';

import 'package:todo_test/features/todo/data/models/todo_model.dart';

abstract interface class TodoLocalDataSource {
  FutureOr<List<TodoModel>> getTodos();
  FutureOr<TodoModel> addTodo(TodoModel todo);
  FutureOr<void> deleteTodo(int id);
  FutureOr<TodoModel> toggleTodoStatus(int id);
}
