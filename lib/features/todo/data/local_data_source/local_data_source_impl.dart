import 'dart:async';

import 'package:todo_test/features/todo/data/local_data_source/local_data_source.dart';
import 'package:todo_test/features/todo/data/models/todo_model.dart';

class LocalDataSourceImpl implements TodoLocalDataSource {
  final Map<int, TodoModel> _storage = {};
  int _nextId = 1;

  @override
  FutureOr<TodoModel> addTodo(TodoModel todo) {
    final int id = _nextId++;
    final TodoModel newTodo = todo.copyWith(id: id);
    _storage[id] = newTodo;
    return newTodo;
  }

  @override
  FutureOr<void> deleteTodo(int id) {
    if (!_storage.containsKey(id)) {
      throw Exception('Todo with id $id not found');
    }
    _storage.remove(id);
  }

  @override
  FutureOr<List<TodoModel>> getTodos() => _storage.values.toList();

  @override
  FutureOr<TodoModel> toggleTodoStatus(int id) {
    if (!_storage.containsKey(id)) {
      throw Exception('Todo with id $id not found');
    }
    final todo = _storage[id]!;
    final updated = todo.copyWith(isCompleted: !todo.isCompleted);
    _storage[id] = updated;
    return updated;
  }
}
